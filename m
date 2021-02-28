Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lGQkr-0007om-Qy
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2021 13:25:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33928)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <James.Bottomley@HansenPartnership.com>)
 id 1lGQko-0007o7-QC
 for grub-devel@gnu.org; Sun, 28 Feb 2021 13:25:18 -0500
Received: from bedivere.hansenpartnership.com ([96.44.175.130]:34048)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <James.Bottomley@HansenPartnership.com>)
 id 1lGQkk-0003p1-0I
 for grub-devel@gnu.org; Sun, 28 Feb 2021 13:25:18 -0500
Received: from localhost (localhost [127.0.0.1])
 by bedivere.hansenpartnership.com (Postfix) with ESMTP id 7ED1912805A5;
 Sun, 28 Feb 2021 10:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=hansenpartnership.com; s=20151216; t=1614536711;
 bh=K4EySbI/iPzlEQEv+qSW4zFtzEbs5sFJpt2oUsC6KGE=;
 h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
 b=gY3uNW+VGwiGRShQ6KPVLgsllmL2IU2nK8BCTxOtMgOlzjxXTksRzynX60qNS2HGo
 hilkKbU0ZEcUUJN+mYj/qHE7KLzYgh6FkBAp9doFcYjRXfn9bHuYvgGSMNXWlCVFdP
 doL325O1PsSGfSIg3zIz3UnmmZ35U3ave9Wyfn0g=
Received: from bedivere.hansenpartnership.com ([127.0.0.1])
 by localhost (bedivere.hansenpartnership.com [127.0.0.1]) (amavisd-new,
 port 10024)
 with ESMTP id cIYzYajYDUYM; Sun, 28 Feb 2021 10:25:11 -0800 (PST)
Received: from jarvis.int.hansenpartnership.com (unknown
 [IPv6:2601:600:8280:66d1::527])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by bedivere.hansenpartnership.com (Postfix) with ESMTPSA id 291F812805A4;
 Sun, 28 Feb 2021 10:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=hansenpartnership.com; s=20151216; t=1614536711;
 bh=K4EySbI/iPzlEQEv+qSW4zFtzEbs5sFJpt2oUsC6KGE=;
 h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
 b=gY3uNW+VGwiGRShQ6KPVLgsllmL2IU2nK8BCTxOtMgOlzjxXTksRzynX60qNS2HGo
 hilkKbU0ZEcUUJN+mYj/qHE7KLzYgh6FkBAp9doFcYjRXfn9bHuYvgGSMNXWlCVFdP
 doL325O1PsSGfSIg3zIz3UnmmZ35U3ave9Wyfn0g=
Message-ID: <7e7ff4df4f7829787387e18d33b13e0f990eed0f.camel@HansenPartnership.com>
Subject: Re: [PATCH] tpm: Don't propagate measurement failures to the
 verifiers layer
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Date: Sun, 28 Feb 2021 10:25:10 -0800
In-Reply-To: <93969746-c4e2-15a0-775e-7221043f2c7f@redhat.com>
References: <20210227230505.2024714-1-javierm@redhat.com>
 <f4c04090e2a0c9623197f5b23ff03a6ad53a1c96.camel@HansenPartnership.com>
 <93969746-c4e2-15a0-775e-7221043f2c7f@redhat.com>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.34.4 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=96.44.175.130;
 envelope-from=James.Bottomley@HansenPartnership.com;
 helo=bedivere.hansenpartnership.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 28 Feb 2021 18:25:19 -0000

On Sun, 2021-02-28 at 18:58 +0100, Javier Martinez Canillas wrote:
> [re-sending since I got a 'Recipient server unavailable or busy'
> error,  sorry if someone gets this email twice]
> 
> Hello James,
> 
> On 2/28/21 8:10 AM, James Bottomley wrote:
> > On Sun, 2021-02-28 at 00:05 +0100, Javier Martinez Canillas wrote:
> > > Currently if an EFI firmware fails to do a TPM measurement for a
> > > file, the error will be propagated to the verifiers framework
> > > which will prevent it to be opened.
> > > 
> > > This mean that buggy firmwares will lead to the system not
> > > booting because files won't be allowed to be loaded. But a
> > > failure to do a TPM measurement isn't expected to be a fatal
> > > error that causes the system to be unbootable.
> > > 
> > > To avoid this, don't return errors from .write and .verify_string
> > > callbacks and just print a debug message in the case of a TPM
> > > measurement failure.
> > 
> > This does seem somewhat the wrong response.  For everyone who is
> > doing measured boot, this will cause a complete break of the
> > verification chain.   It looks like this is likely the fault of the
> > bios vendor, so
> 
> I don't see how that would be the case. For anyone doing measured
> boot, they can check the TPM event log to verify what has been
> measured during the boot path.

No, they can't ... that's the point, the log will no longer verify
because of the failure.  That's why this is a break in the measurement
chain.  If you're requesting verified boot, which is an opt-in by
inserting the TPM grub module, this is an unrecoverable failure.

>  It's up to attestation software to check that and not
> be enforced by the bootloaders in my opinion.
> 
> As far as I can tell there is nothing in the TCG specs that mention
> that a failure to measure should prevent a system to boot.

The point I'm making are that the specs are somewhat badly written so
as not to contemplate failure like this.  The reason a UEFI TCG event
write fails in this case is probably because there is insufficient log
space (if it were a TPM failure, it would have failed and been disabled
early in the boot sequence).

The UEFI BIOS vendor is supposed to ensure enough space in the logs and
if they don't the problem needs to be reported back to them.

> For me this is just a by-product of using the verifier framework as a
> way to hook the TPM measurements into the file open path. It's not
> really a verification, buffers passed aren't validated like with
> other verifiers.
> 
> > why not push it back to source by failing the boot rather than
> > deferring the problem so it lands on the measured boot
> > implementors.
> > 
> > This looks like a simple fault in the UEFI vendor (likely
> > insufficient log space), can't you simply force the motherboard OEM
> > to issue a fix rather than adding a work around to the open source
> > project that first detects it.
> > 
> 
> You are looking through the lenses of the people doing trusted boot
> but what about those who are not? For them, they just updated GRUB
> and now the machine doesn't boot.

The verifiers are optional ... if they just updated grub but don't
intend to do a measured boot, why did they insert the grub tpm verifier
module?

>  They don't care or might even know what a TPM is, they just want to
> boot their OS.

Then, as I said, why would they insert the TPM grub module?

> And in many cases the faulty firmware is from a vendor that doesn't
> even provide firmware updates or at least doesn't provide them
> through LVFS.
> 
> So now the user (who can't boot their machine) has to report the
> issue, wait for a firmware fix and figure out a way to update it. For
> my this is not acceptable and quite antisocial for users.

Isn't the fix for the user to report the problem either directly or to
you for onward transmission to the UEFI vendor and then stop their
current boot from inserting the TPM module, which will remove the
failing verifier? That is assuming they don't want or are OK not doing
measured boot ... if it's a requirement, then I agree they have no
choice but to wait for the BIOS to be fixed.

James



