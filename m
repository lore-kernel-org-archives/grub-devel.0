Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OnqTE-0002D1-29
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 06:11:08 -0400
Received: from [140.186.70.92] (port=55900 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OnqTA-0002Ch-JF
	for grub-devel@gnu.org; Tue, 24 Aug 2010 06:11:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnqT9-0008Fj-EJ
	for grub-devel@gnu.org; Tue, 24 Aug 2010 06:11:04 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:38174)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnqT9-0008Fc-3Y
	for grub-devel@gnu.org; Tue, 24 Aug 2010 06:11:03 -0400
Received: by wye20 with SMTP id 20so351733wye.0
	for <grub-devel@gnu.org>; Tue, 24 Aug 2010 03:11:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=WECA5I9NYahsk5AgfuHkKA6MFjEfnqQ1MNxWsJ+z6B0=;
	b=VB9BxTl5Xm+cCtK3efCFTJ3g+iBLiKCpyDNwS+6Nxp2yrAciuw8/M20xwMi9VZIXfF
	4ZjKK+KYMtzcIPFtKPvvmo9YmjND6D44b++7ZiEkwS/FRs50uWIDktWhGB0TKe13I5h2
	Q3AiJUjsiy8mQHaDzaryJHRVrSIFCWsOnVzaw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=rPKeoBsPD2M4OcjKi8884qR87L5D+CdtlfIe7SLWUpdcyt1Ff5gIoGIbA2ST0+v5OD
	wQYUWLLxPCvfaVrjo6cuH2hILE7ZAremY7sQxJiMpTCAJg3yFjcu8o2cqOtQasj30Hgx
	WEx+kwAPIJIkNBo2r4JXjIQ1trEqAtteOgN9U=
Received: by 10.227.128.8 with SMTP id i8mr5816775wbs.91.1282644662368; Tue,
	24 Aug 2010 03:11:02 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Tue, 24 Aug 2010 03:10:42 -0700 (PDT)
In-Reply-To: <AANLkTinKiF0fjx8S5Wvjz0KLiKW9uwFLpChLXLmL7ui9@mail.gmail.com>
References: <AANLkTik3JNoyx=PFgJZyJTWzParZOmF7+TDnAWRn1hRd@mail.gmail.com>
	<AANLkTinKiF0fjx8S5Wvjz0KLiKW9uwFLpChLXLmL7ui9@mail.gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Tue, 24 Aug 2010 15:40:42 +0530
Message-ID: <AANLkTikn-inWp0DakoDxasUnHc2Y5tTML0NJFBa6GmT6@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Automake build system merge into mainline
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Aug 2010 10:11:05 -0000

On Tue, Aug 24, 2010 at 13:02, BVK Chaitanya <bvk.groups@gmail.com> wrote:
> On Tue, Aug 24, 2010 at 12:08 PM, KESHAV P.R. <skodabenz@gmail.com> wrote=
:
>> What about bzr experimental branch
>> http://bzr.savannah.gnu.org/r/grub/branches/experimental and
>> grub-extras http://bzr.savannah.gnu.org/r/grub-extras . =C2=A0Will
>> "export GRUB_CONTRIB" still work for grub-extras with the new build
>> system. I particularly want lua and zfs modules (for packaging grub2
>> for efi).
>
>
> Experimental branch will be updated very soon (by phcoder or me). =C2=A0I
> don't think export GRUB_CONTRIB works with automake. =C2=A0I have never
> tried it before and did not bother to test it. =C2=A0I will try to fix it
> ASAP.
>
>
>> Is it possible to include btrfs
>> http://lists.gnu.org/archive/html/grub-devel/2010-08/msg00020.html in
>> grub-extras atleast untill the GPL version issues are sorted out.
>> Please include config support for x86_64-efi also. Thank you.
>
>
> I assume you mean, grub-extras with x86_64-efi platform and yes i will.
>

I want btrfs support
https://code.launchpad.net/~csurbhi/btrfs-grub2/btrfs-grub2 or
grub-devel patches to be integrated into grub-extras for the time
being, and allow building grub2 with grub-extras in i386-pc,
x86_64-efi and i386-efi using the new build system. For i386-pc I use
the bzr main trunk, while I use the bzr experimental branch for both
x86_64-efi and i386-efi.


-- Keshav

