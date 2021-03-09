Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lJhMy-0000Nj-Hx
	for mharc-grub-devel@gnu.org; Tue, 09 Mar 2021 13:46:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1lJhMx-0000LO-Fi
 for grub-devel@gnu.org; Tue, 09 Mar 2021 13:46:11 -0500
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c]:35348)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1lJhMv-0000Ag-O0
 for grub-devel@gnu.org; Tue, 09 Mar 2021 13:46:11 -0500
Received: by mail-lf1-x12c.google.com with SMTP id e7so28883806lft.2
 for <grub-devel@gnu.org>; Tue, 09 Mar 2021 10:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=R61kuTDpFYz5OCOdd/dWM5xCFN5QXFSVSppR5RIbaNY=;
 b=jwvpzPp8fQSUZfptZBMLTXrfmjXshcMk3pay14/fV3mFtxE+3xZT+mbzR5Km7H6Jxv
 vxbCF20StUmaoxYgvzAung0CWI4HLHJJFkoWvSezK6u1IrwHiMdju/nnfK6rpfYFz9S+
 uOjmA+6RPhEAtHkr/m+kB4zs1N3I4mHzDBSYqS8hmd5x72uYfgcQA0YMaH5jF1vqmBEQ
 TBTBjSieht2oEfFTmpkL0uwWPXBkKnfVGyexAHWqqKHwnH37uGM5dlXZikPjh677sDzx
 JMbw6i49vUHJS25u10zT8eJjnF2XSMlcV8sGjnRNmtybpGKkKGfLRV0booQYdqnhIubs
 0M4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=R61kuTDpFYz5OCOdd/dWM5xCFN5QXFSVSppR5RIbaNY=;
 b=fRAl/eDd7yWFtpd3WanslfdpC0e2OlnQHVQyPQGx1w1LiAPkhDiWrTRzIsc+E3Nez3
 GJXqM8KEjgHBAiA1lnfG2LOPne4QSJgb6RtKeekKVSymhuxDChU4nQ6EaZVpErcJ1GsO
 5SRxfuwCsx/9fMfPcK/h271gpoOy5u/cKqU2XizaqSDEoSI7ZYdsjkJtKP2vwGP0s9ul
 slfOiLYLtzW5XIE1LhQzBSfXF72wtcoSewqE4jEQ9BmICWPFh5qEzMRqWgtgIl48H22J
 Z9jDEUJpfdkK2RH0CjBuCqW+TZD+yy51yrlPhx1MSUJY3KcA56gdLLE2OjvNPkq+wkFK
 KDkw==
X-Gm-Message-State: AOAM532hlYN3mDE76Z3vCkt0aYQqGRKStcw6j+t4RQq8TUMMH8FyOHHT
 sWSia8Xm4YJ86SdsLChIMZmUlh6z0wJS85Typ+W7c8d1
X-Google-Smtp-Source: ABdhPJzO0xOflqEBkM9ExQve6r9SoLbuRt+z7pJWhHOXDgh+u6KplFoaM/idg+BPU9sOEyDXYpnfcLWsDSYOs02Szvg=
X-Received: by 2002:ac2:5a11:: with SMTP id q17mr18946537lfn.354.1615315566288; 
 Tue, 09 Mar 2021 10:46:06 -0800 (PST)
MIME-Version: 1.0
References: <20210305121126.23928-1-mchang@suse.com>
 <CADWks+bYZCws0V3D_aXJ1YN+=xVS6OGdY+Xq4xvJ9-ERYGrxjw@mail.gmail.com>
 <20210305133430.GA30371@mercury>
 <CADWks+a17CDUrzzWaNR9mPAaLC=_-NTfTf1QekpH7fr_7QXKBg@mail.gmail.com>
 <20210308045905.GD5747@mercury>
In-Reply-To: <20210308045905.GD5747@mercury>
From: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Date: Tue, 9 Mar 2021 19:45:55 +0100
Message-ID: <CAChj19Of7Z684ywMz13N3CEzZObLMNXfvucKuAiRHeo7k1LBLQ@mail.gmail.com>
Subject: Re: [PATCH] Add chainloaded image as shim's verifiable object
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Dimitri John Ledkov <dimitri.ledkov@canonical.com>,
 Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::12c;
 envelope-from=thomas.frauendorfer@gmail.com; helo=mail-lf1-x12c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 09 Mar 2021 18:46:11 -0000

On Mon, Mar 8, 2021 at 5:59 AM Michael Chang via Grub-devel
<grub-devel@gnu.org> wrote:
>
> On Fri, Mar 05, 2021 at 01:49:00PM +0000, Dimitri John Ledkov wrote:
> > On Fri, Mar 5, 2021 at 1:34 PM Michael Chang <mchang@suse.com> wrote:
> > >
> > > On Fri, Mar 05, 2021 at 12:21:49PM +0000, Dimitri John Ledkov wrote:
> > > > This is not an oversight but intentional.
> > > >
> > > > Currently there is no chainloader support with SBAT as further
> > > > development is required to ensure policy is applied correctly. Once
> > > > SBAT support for chainloading is defined, it will be introduced.
> > >
> > > Hm. What I heard is that shim wouldn't enfore SBAT validation for the
> > > "indirect" image loaded by grub for now. So we should still able to
> > > boot, eg, kernel and other efi image loaded by grub which is still in
> > > lacking of SBAT support.
> > >
> >
> > There is a difference between chainloading a new bootloader, or
> > booting a linux kernel.
> > When chainloading a different grub that is verified by the vendor-db
> > in shim, sbat should be enforced, if the current grub has sbat.
> > When chainloading windows bootmgr, which is signed by things in db,
> > sbat need not be enforced.
>
> Can't this be done in shim and shim_lock itself ? It should be able to
> discern that the .sbat is missing and therefore skip vendor-db. For the
> linux distribution they should only take care rotating out their signing
> keys for this boothole2 update and use shim_lock to reject degrarded
> pre-boothole2 grub release.
>
> Or did I miss anything here ?

As far as I understand it there is one thing to keep in mind when
using chainloader with the upcoming shim:

If a new vulnerability is discovered in Grub any time in the future,
then the SBAT revocation has to be done for the Shim, not Grub.
Then a new Shim would need to blacklist all vulnerable Grub versions
that were signed with the embedded key.

This is because a new, fixed Grub would still load the vulnerable Grub
through chainloader and Shim would accept it because it does not check
the SBAT section on that verification path.

Of course the revocation can be handled on a per distribution / product basis.

But this is probably something to discuss on the shim review board.

