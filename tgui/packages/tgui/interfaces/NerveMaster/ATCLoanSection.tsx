import { useState } from 'react';
import { Button, NumberInput } from 'tgui-core/components';

import { useBackend } from '../../backend';
import {
  FONT_BODY,
  INK,
  INK_FAINT,
  SEAL_RED_SOFT,
  sectionHeaderStyle,
} from '../common/parchment';
import type { AtcLoanState, Data } from './types';

export const ATCLoanSection = (props: { atc_loan: AtcLoanState }) => {
  const { act } = useBackend<Data>();
  const { atc_loan } = props;
  const [amount, setAmount] = useState(atc_loan.min);
  // TA EDIT START
  const labels = atc_loan as AtcLoanState & {
    authority_capital?: string;
    authority_lower?: string;
    authority_possessive?: string;
    authority_purse?: string;
    trade_company?: string;
    pledge_grace_capital?: string;
  };
  const authorityLower = labels.authority_lower || 'the Crown';
  const authorityPurse = labels.authority_purse || "Crown's Purse";
  const tradeCompany = labels.trade_company || 'Azurian Trading Company';
  const pledgeGrace = labels.pledge_grace_capital || "The Burghers' grace";
  // TA EDIT END

  if (!atc_loan.can_view) {
    return null;
  }
  if (
    !atc_loan.available &&
    atc_loan.loans_drawn === 0 &&
    !atc_loan.arrears_consumed
  ) {
    return null;
  }

  return (
    <div>
      <div style={{ ...sectionHeaderStyle, marginTop: 0 }}>{tradeCompany} - Company Clerk&apos;s Bench</div>
      <div style={{ color: INK, marginBottom: '6px' }}>
        {atc_loan.available ? (
          <>
            The ATC receives applications for an emergency loan of{' '}
            <b>
              {atc_loan.min}m to {atc_loan.max}m
            </b>{' '}
            on the Company&apos;s standing credit, at the customary{' '}
            <b>{atc_loan.interest_pct}% interest</b> charged against the
            principal. The arrears grace stands forfeit on draw - should{' '}
            {authorityLower} miss its next payroll, the realm enters
            sequestration without warning. Window closes on Day{' '}
            {atc_loan.closed_day}.
          </>
        ) : (
          atc_loan.blocker || 'No loan available right now.'
        )}
      </div>
      {!!atc_loan.arrears_consumed && (
        <div
          style={{
            color: SEAL_RED_SOFT,
            fontSize: FONT_BODY,
            marginBottom: '6px',
          }}
        >
          Outstanding to the Company: <b>{atc_loan.outstanding}m</b>. All
          inflow into the {authorityPurse} is skimmed against the debt until
          it is settled. {pledgeGrace} is forfeit; the next missed payroll
          skips arrears and goes straight to sequestration.
        </div>
      )}
      {atc_loan.loans_drawn > 0 && (
        <div
          style={{ color: INK_FAINT, fontSize: FONT_BODY, marginBottom: '6px' }}
        >
          Loans taken this week: {atc_loan.loans_drawn}.
        </div>
      )}
      {!!atc_loan.available && (
        <div
          style={{
            display: 'flex',
            alignItems: 'center',
            gap: '8px',
          }}
        >
          <span>Amount:</span>
          <NumberInput
            value={amount}
            minValue={atc_loan.min}
            maxValue={atc_loan.max}
            step={50}
            stepPixelSize={4}
            width="80px"
            onChange={(v: number) => setAmount(v)}
          />
          <span>m</span>
          <span style={{ color: SEAL_RED_SOFT }}>
            (owe {Math.round(amount * (1 + atc_loan.interest_pct / 100))}m)
          </span>
          <Button.Confirm onClick={() => act('take_atc_loan', { amount })}>
            Take Loan
          </Button.Confirm>
        </div>
      )}
    </div>
  );
};
