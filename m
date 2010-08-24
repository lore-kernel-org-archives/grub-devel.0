Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Onnzx-0007yw-71
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 03:32:45 -0400
Received: from [140.186.70.92] (port=49708 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Onnzu-0007y3-Nm
	for grub-devel@gnu.org; Tue, 24 Aug 2010 03:32:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1Onnzt-0002L7-NO
	for grub-devel@gnu.org; Tue, 24 Aug 2010 03:32:42 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:41485)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1Onnzt-0002L3-Iz
	for grub-devel@gnu.org; Tue, 24 Aug 2010 03:32:41 -0400
Received: by ewy28 with SMTP id 28so3411499ewy.0
	for <grub-devel@gnu.org>; Tue, 24 Aug 2010 00:32:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Eyba3i3K6NBYadcrkVVqjnyEFYZWqRoifNvlpBX0dmQ=;
	b=b9PYW1fOxNpWPAEOI6UwICD0qJiVmhf3XvMp+nQHBPGXP4StKYNFPHVWHLBQgQc5w3
	m5rwPwysU62llInCdufofsT311E6B6i6zcunzdxD0/o73Zd/561gaNrIPgrhbh4IalTz
	HVJDn+njiMR6sztDH+C48e+1lmNQgWsXVTcJc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=AFNqzxVohO5XkkKpwVAeFjpL9jso24Ubd4KdYSJdGGldkeyOGDCOgepcV4pPwWjH0g
	j+6th5ExPhB8v7rt/Lpnyd0yeWybdYYlsxrIGCR2AwYfrhPlJOqm+Ma7AL+xO4bcMBHV
	b7a8tuPu4TLkhxHyvGEYu3K9qqtS+YzAn29Yk=
MIME-Version: 1.0
Received: by 10.213.82.11 with SMTP id z11mr3879806ebk.29.1282635160741; Tue,
	24 Aug 2010 00:32:40 -0700 (PDT)
Received: by 10.14.119.144 with HTTP; Tue, 24 Aug 2010 00:32:40 -0700 (PDT)
In-Reply-To: <AANLkTik3JNoyx=PFgJZyJTWzParZOmF7+TDnAWRn1hRd@mail.gmail.com>
References: <AANLkTik3JNoyx=PFgJZyJTWzParZOmF7+TDnAWRn1hRd@mail.gmail.com>
Date: Tue, 24 Aug 2010 13:02:40 +0530
Message-ID: <AANLkTinKiF0fjx8S5Wvjz0KLiKW9uwFLpChLXLmL7ui9@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Tue, 24 Aug 2010 07:32:44 -0000

On Tue, Aug 24, 2010 at 12:08 PM, KESHAV P.R. <skodabenz@gmail.com> wrote:
> What about bzr experimental branch
> http://bzr.savannah.gnu.org/r/grub/branches/experimental and
> grub-extras http://bzr.savannah.gnu.org/r/grub-extras . =A0Will
> "export GRUB_CONTRIB" still work for grub-extras with the new build
> system. I particularly want lua and zfs modules (for packaging grub2
> for efi).


Experimental branch will be updated very soon (by phcoder or me).  I
don't think export GRUB_CONTRIB works with automake.  I have never
tried it before and did not bother to test it.  I will try to fix it
ASAP.


> Is it possible to include btrfs
> http://lists.gnu.org/archive/html/grub-devel/2010-08/msg00020.html in
> grub-extras atleast untill the GPL version issues are sorted out.
> Please include config support for x86_64-efi also. Thank you.


I assume you mean, grub-extras with x86_64-efi platform and yes i will.




--=20
bvk.chaitanya

