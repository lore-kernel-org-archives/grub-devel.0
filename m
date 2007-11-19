Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iu9iK-0008N6-CR
	for mharc-grub-devel@gnu.org; Mon, 19 Nov 2007 11:43:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Iu9iH-0008HO-JK
	for grub-devel@gnu.org; Mon, 19 Nov 2007 11:43:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Iu9iE-00089s-NR
	for grub-devel@gnu.org; Mon, 19 Nov 2007 11:43:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Iu9iE-00089e-HS
	for grub-devel@gnu.org; Mon, 19 Nov 2007 11:43:06 -0500
Received: from nz-out-0506.google.com ([64.233.162.232])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joao.sauer@gmail.com>) id 1Iu9iD-0000Cc-V8
	for grub-devel@gnu.org; Mon, 19 Nov 2007 11:43:06 -0500
Received: by nz-out-0506.google.com with SMTP id f1so1319178nzc
	for <grub-devel@gnu.org>; Mon, 19 Nov 2007 08:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=UBVtRi3q2F80s6n7RKegrJiOmPpwtj0dRwG+IJpsyGk=;
	b=ny+hY8PN3PbwMTI8FCUSzq2TXLkTpyaMHupCIQYgyREiW9vuSKu9XK08mX3ePL0QX64040K7T0++vSJ2KHn2quIIIBVB7souWQHdgq7qQWU3zzGlY+MMZPaznDVNylSQ9PEh5dONWfYrw5gq8qhAwUgp4cABjn3jYlV7QsKzcQU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ERKW5lujoLqxdLv+UqUz09kQotLOMIHOVCFTHe9YC27ybt2FoOJxPiOqTAGfx9IDFA28UX0bNVgE6zv/UYtbPhVfJx2c+IdouiqTIQveHHFiDxHLDTMjDyTUH9IUHess2cAv6XvRHXe3kwn6jwpq7lHwma9bZ8IC/Zi7fppX9TU=
Received: by 10.142.212.19 with SMTP id k19mr1166129wfg.1195490584508;
	Mon, 19 Nov 2007 08:43:04 -0800 (PST)
Received: by 10.142.164.8 with HTTP; Mon, 19 Nov 2007 08:43:04 -0800 (PST)
Message-ID: <17a7940a0711190843p61254863xb7a8102b5698418c@mail.gmail.com>
Date: Mon, 19 Nov 2007 11:43:04 -0500
From: "=?ISO-8859-1?Q?Jo=E3o_Guilherme_Sauer?=" <joao.sauer@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <17a7940a0711190840n48a28fffwb7c0afe5952c67cf@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <17a7940a0711190840n48a28fffwb7c0afe5952c67cf@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Help in grub config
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
X-List-Received-Date: Mon, 19 Nov 2007 16:43:10 -0000

Hi Guys,

I would like to changemy grub to enter only when I press the F12
button. If this key is not pressed, the grub will enter in the linux.
So, here is my menu.lst:
**************************************************
default=3D0
timeout=3D5
splashimage=3D(hd0,2)/boot/grub/splash.xpm.gz

title Red Hat Linux
        root (hd0,2)
        kernel /boot/vmlinuz-2.4.20-8sysemu ro root=3DLABEL=3D/ hdc=3Dide-s=
csi
        initrd /boot/initrd-2.4.20-8.img

title Windows XP
        root (hd0,0)
        chainloader +1
        makeactive
 **************************************************
So, explain again:
1- If I don't press F12 key, I would like that the grub select the default;
2- If I press F12 key, I would like that the grub select the other option.

I know that is possible to assign the F12 to enter command, but by
this way, I will go enter in the default option and not in the other
option.

How I can do this?

thanks a lot,
Jo=E3o


