Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ja2Xz-0001dq-S9
	for mharc-grub-devel@gnu.org; Fri, 14 Mar 2008 01:33:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ja2Xx-0001dl-PV
	for grub-devel@gnu.org; Fri, 14 Mar 2008 01:33:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ja2Xv-0001cN-CN
	for grub-devel@gnu.org; Fri, 14 Mar 2008 01:33:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ja2Xv-0001cK-6K
	for grub-devel@gnu.org; Fri, 14 Mar 2008 01:33:35 -0400
Received: from ti-out-0910.google.com ([209.85.142.185])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ja2Xu-00020e-LE
	for grub-devel@gnu.org; Fri, 14 Mar 2008 01:33:35 -0400
Received: by ti-out-0910.google.com with SMTP id a20so1433569tia.10
	for <grub-devel@gnu.org>; Thu, 13 Mar 2008 22:33:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=jwW1dYN2YeoQpgBgt65ZBJ7H5x5d+/4bgaC6gZqsqzg=;
	b=pDjaQ5XnAjhtIdL/709fKUAouDdtNoBk0BDRhdb4KRPFfcm47wkBaaHjAqW9Poa/iJaIgvEdPI2ZqlRaquo/QOdKdiJnCWoBqYNdmUDucBrOJJubuLPXA2MNGPMr3I6lJVSdar9PYU2U0mR7JN7oREBFqAWnKX7WAGt9KUvjuQQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ilP9ERUWTrcmMGsGO6qQiGM87pXMHk9rwhF+7g9E3btuzCF1cTf8tphVJs1yRDSk2xZLvFxkfPHZjs9qC0/BvO1ktTezT7TT+0PhrvUwwJMHYLKPv2cX0h8sPOgx9OVfyvGrI5QN+O1sDUZ6kJsk9QrNbpCRT0wx0GJOJMqfGmI=
Received: by 10.110.32.9 with SMTP id f9mr3371484tif.8.1205472810747;
	Thu, 13 Mar 2008 22:33:30 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Thu, 13 Mar 2008 22:33:30 -0700 (PDT)
Message-ID: <ca0f59980803132233l5d9f6b8em96e911bd7bca67b3@mail.gmail.com>
Date: Fri, 14 Mar 2008 13:33:30 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <47D9B1CF.30801@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980803050049x2d88e6a0tc10b6e91dadc7e26@mail.gmail.com>
	<47D16136.1060705@nic.fi>
	<ca0f59980803090833i9ef132crbe0bbcd35adfed3a@mail.gmail.com>
	<ca0f59980803100853h67c73aeh8ffee0552e3fbc78@mail.gmail.com>
	<47D6F556.9040500@t-online.de>
	<ca0f59980803112226o24a602eyfafcb20151e7d37c@mail.gmail.com>
	<47D9B1CF.30801@t-online.de>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] cdrom access patch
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
X-List-Received-Date: Fri, 14 Mar 2008 05:33:38 -0000

On Fri, Mar 14, 2008 at 6:59 AM, Christian Franke
<Christian.Franke@t-online.de> wrote:
> Bean wrote:
>  > On Wed, Mar 12, 2008 at 5:10 AM, Christian Franke
>
> > <...> wrote:
>  >
>  >> Bean wrote:
>  >>  > ...
>  >>
>  >>
>  >>  > After some testing, i think the new version has some compatible issue,
>  >>  > i remember Christian Franke reports that some bios doesn't support int
>  >>  > 42 for cdrom, so grub_biosdisk_check_int13_extensions will fail. Would
>  >>  > someone check if func 4b01 (the first patch cd.diff) works in such
>  >>  > situation ?
>  >>  >
>  >>  >
>  >>
>  >>  cd.diff works on this specific PC (Asus A8N, Phonix-Award BIOS), CD
>  >>  appears as hd31.
>  >>
>  >>  BTW: grub_biosdisk_iterate should IMO always expose the boot_drive (see
>  >>  my latest patch).
>  >>  With current CVS and cd.diff, the boot_drive would not be visible in
>  >>  'ls' if e.g 0x80=HDD, 0x82=boot CD (as seen on some old Laptop).
>  >>
>  >
>  > Thanks for the tip, please test the new patch, it start scanning for
>  > cdrom if the boot drive is larger than the last harddisk.
>  >
>  >
>
>  OK, also on this Laptop. CD appears as hd2 in 'ls'.
>
>  Patch is IMO good to go.

thanks a lot for your testing. if nobody objects, i would like to
commit it soon.

-- 
Bean


