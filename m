Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LLB2B-0004oG-Fx
	for mharc-grub-devel@gnu.org; Fri, 09 Jan 2009 01:39:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LLB29-0004oA-TN
	for grub-devel@gnu.org; Fri, 09 Jan 2009 01:39:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LLB27-0004ny-Un
	for grub-devel@gnu.org; Fri, 09 Jan 2009 01:39:53 -0500
Received: from [199.232.76.173] (port=41240 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LLB27-0004nv-JF
	for grub-devel@gnu.org; Fri, 09 Jan 2009 01:39:51 -0500
Received: from rv-out-0708.google.com ([209.85.198.241]:62389)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LLB27-0002dn-7i
	for grub-devel@gnu.org; Fri, 09 Jan 2009 01:39:51 -0500
Received: by rv-out-0708.google.com with SMTP id k29so11100099rvb.6
	for <grub-devel@gnu.org>; Thu, 08 Jan 2009 22:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=PtGYY3VUudnoQjj8+pFQe6rCOP59E8nqff/3xFs7AHA=;
	b=UtVCkDPBLdDEz9UU4nhLau4oEzdZT2pwTHsEW8KJuvCxtoxnObHNt0KGVD/Yk0yp24
	4tUfy/eNGoBcFRFGXu7koilFpDcQyfWMuvk/qTQ9q5d+mXrxlxs7m/bm2mtbu/UJowcn
	NHXlwZdLdBlIAEHu4juXJky+NnJOd0otjn5Ck=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=i0PgAgcjANmhXo4NYuuHCRBczelU/YfUY2BBbyGl6gTh+XR8B+piaMppJDdAwPDA67
	vUUQ0tjGUsuLpGzMuTcxn2Zqsa6xMMp+WZf8XfhrOZqpYD/ce4Ah8EVZ1crIimLz6iiv
	+2Xh1Ps1847maRWA/jMa6bWX+H3eLSlAlw56Q=
Received: by 10.114.56.1 with SMTP id e1mr16623652waa.150.1231483189914;
	Thu, 08 Jan 2009 22:39:49 -0800 (PST)
Received: by 10.114.13.4 with HTTP; Thu, 8 Jan 2009 22:39:49 -0800 (PST)
Message-ID: <ca0f59980901082239oa137e79ibc79f1a42c69de5c@mail.gmail.com>
Date: Fri, 9 Jan 2009 14:39:49 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200901081659.34166.turkersezer@tsdesign.info>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901071646m73fc04c3v6c0f6120373db204@mail.gmail.com>
	<200901080352.09829.turkersezer@tsdesign.info>
	<200901081659.34166.turkersezer@tsdesign.info>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI Boot on MacPro
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 09 Jan 2009 06:39:54 -0000

On Thu, Jan 8, 2009 at 10:59 PM, T=FCrker SEZER <turkersezer@tsdesign.info>=
 wrote:
> On Thursday 08 January 2009 03:52:09 T=FCrker SEZER wrote:
>> On Thursday 08 January 2009 02:46:55 peter cros wrote:
>> > If not using refit, but using 'bless' from macosx - then grub.efi need=
s
>> > to be in an hfsplus partition on the usb stick.
>>
>> Hmm, thats insteresting point. I used bless but didnt create hfsplus
>> partition. I will try it tomorrow.
>
> I tried this now. Formatted usb with disk utility and then bless it again=
. It
> shows "EFI Boot" at startup, but when i choose this option, it opens OS X=
.
> There is no grub menu, different screen etc. It boots with normal way.
>
> I added a grub.cfg for test. I add distro files to usb and create cfg fil=
e as
> below[1].
>
> note: There is 2 harddisk on machine (at slot1 and slot2). They are mirro=
red
> with soft-raid.

Hi,

If the grub menu doesn't show at all, it's probably because efi
firmware is 64-bit, perhaps you can try the x86_64-efi version.

--=20
Bean


