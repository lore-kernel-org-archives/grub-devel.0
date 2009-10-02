Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mtolu-0002EU-TG
	for mharc-grub-devel@gnu.org; Fri, 02 Oct 2009 16:30:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mtols-0002DW-Tv
	for grub-devel@gnu.org; Fri, 02 Oct 2009 16:30:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mtolo-0002Ag-9f
	for grub-devel@gnu.org; Fri, 02 Oct 2009 16:30:32 -0400
Received: from [199.232.76.173] (port=38627 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mtolo-0002AX-0M
	for grub-devel@gnu.org; Fri, 02 Oct 2009 16:30:28 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:57693)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mtoln-0002Pu-Gz
	for grub-devel@gnu.org; Fri, 02 Oct 2009 16:30:27 -0400
Received: by fxm1 with SMTP id 1so1323513fxm.31
	for <grub-devel@gnu.org>; Fri, 02 Oct 2009 13:30:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=DNv0yy8D7+e7dYP85J6xzPos+96eUZeihFwsnsajj8k=;
	b=ldLwEToZsqKcUW3D5q+tybBAsWPCeSvgrXaNmNtFsTweqLKrwwHLwjtzjw14+SHZnS
	ZtXbF+CNykB0GXybdkXsyG747lrJNJqx+McWMDFsDT9FdOlVLsn10BlM9uMQv0Ilaguw
	N4j0Pr3pEdO95O1HUy1AAJ7u1puIMuk6THkiU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=sNjrSrOzhNq9wujub7cVaTFsudWeP/3RqU+2vKh2jC3L1qgqywGfOX4VsPEIn4cBJN
	qsZVBs/tdC4gIigKOGAllz19g6a682zAmnjPDBu0zaOeZHpnrKz2Mv5xTQVcsmV18waX
	T+KUQWoGC2U2bszy8h5b96/hQRzMH7ga5+R3c=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.8.36 with SMTP id 36mr2796287fgh.7.1254515426228; Fri, 02 
	Oct 2009 13:30:26 -0700 (PDT)
In-Reply-To: <48f46e890910012219p532d62c5j76639080867e72de@mail.gmail.com>
References: <a5d587fb0910010817o1bfffb38vb9b76ee79637b7a1@mail.gmail.com>
	<ca0f59980910010848s62564675jbbf39e9252ccf474@mail.gmail.com>
	<a5d587fb0910011129x1aadc515k9358d4d4320c0fb7@mail.gmail.com>
	<ca0f59980910011255o7a21fec3x1f5a89f3c77f6a39@mail.gmail.com>
	<48f46e890910012219p532d62c5j76639080867e72de@mail.gmail.com>
Date: Fri, 2 Oct 2009 22:30:26 +0200
X-Google-Sender-Auth: 86c69264f7110c02
Message-ID: <a5d587fb0910021330n249343b9l3025c6cafe23f1bf@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Creating an (Apple) EFI bootable media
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
X-List-Received-Date: Fri, 02 Oct 2009 20:30:33 -0000

2009/10/2 Peter Cros <pxwpxw8@gmail.com>:
> OSX bless works for me with grub.efi in any hfsplus partition using the f=
orm
> =C2=A0 bless --folder /xyz=C2=A0 --file /xyz/grub/grub.efi
> (if the file paths are correct - I use GUI and drag the file icon onto a
> terminal commandline)
>
> However it is not always necessary to bless. On Apple Mac, the UEFI spec
> will boot *.efi=C2=A0 without needing to be blessed, and without refit, i=
f it
> fits the naming convention in the UEFI spec. So a simple bootable package
> can be built.
>
> http://www.uefi.org/specs/ -
> =C2=A0EFI System Partition Subdirectory Registry
> =C2=A0UEFI Specification Version 2.3
> =C2=A03.4.1.1 Removable Media Boot Behavior - Table 9. UEFI Image Types
>
> If grub.efi is renamed to bootx64.efi or bootia32.efi and placed in fat32=
 or
> hfsplus tree /efi/boot, it will then be shown on the restart with Optiion
> key.
>
> However to get an automatic default boot, probably requires the bless for=
m
> with the --setBoot option.
>
> For Apple Mac with 64 bit EFI -
> =C2=A0pxw@im:~/test$ tree efi
> =C2=A0efi
> =C2=A0`-- boot
> =C2=A0=C2=A0=C2=A0=C2=A0 |-- bootx64.efi
> =C2=A0=C2=A0=C2=A0=C2=A0 |-- bootx64.icns
> =C2=A0=C2=A0=C2=A0=C2=A0 `-- grub.cfg
>

This sounds like an easy way of creating boot media from non-Apple OS.

I will try that and also a different brand of flash. I am sure I
booted these machines from flash before.

Thanks

Michal


