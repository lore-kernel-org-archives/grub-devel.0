Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JWW9w-0004Tr-3p
	for mharc-grub-devel@gnu.org; Tue, 04 Mar 2008 07:22:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JWW9t-0004Sq-36
	for grub-devel@gnu.org; Tue, 04 Mar 2008 07:22:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JWW9p-0004Rk-KQ
	for grub-devel@gnu.org; Tue, 04 Mar 2008 07:22:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JWW9p-0004Rh-HK
	for grub-devel@gnu.org; Tue, 04 Mar 2008 07:22:09 -0500
Received: from ti-out-0910.google.com ([209.85.142.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1JWW9p-00052v-5e
	for grub-devel@gnu.org; Tue, 04 Mar 2008 07:22:09 -0500
Received: by ti-out-0910.google.com with SMTP id a20so971425tia.10
	for <grub-devel@gnu.org>; Tue, 04 Mar 2008 04:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=qZI4pPkg8F6lruTEQRjDvDvZTxhfgyRRpjVrxKenD/U=;
	b=fRPDT99hjNrbKQSvuJ9IttP+v5h3PBdt7qCMJHFfNiTqrKeWQVB+byCtuNjAjOoTR44c3Zws5bulTxKXOhgX1mZyDumxAV1g9APx9OZOK3JW1CNSZoXziT5QshRJ7R8ZMOsi5wGmYRkcjkpq40GE74VQmDcapygQ5htkzxQU4UI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=rHT7U+xhUyzPDwf2cIsffxIWPllw/25A2BBBNhdx/p8FeEsJvhcOiuYamPURVEJRWQsEybInKaBL9PUxexdC1oVXlUPVncSoA06h5Xn+i/dtaaP0uA4ccpU3uSp2+c+tNkzJ/GHOfdQSqJ4VXyoEAbPl2fdFaEsRNQQ5dLN+Kew=
Received: by 10.150.200.8 with SMTP id x8mr448846ybf.80.1204633325207;
	Tue, 04 Mar 2008 04:22:05 -0800 (PST)
Received: by 10.70.16.20 with HTTP; Tue, 4 Mar 2008 04:22:05 -0800 (PST)
Message-ID: <5cc84b460803040422m650f23cbkd09e8a2f7702bae7@mail.gmail.com>
Date: Tue, 4 Mar 2008 12:22:05 +0000
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_284_33485976.1204633325210"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: eltorito support ..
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
X-List-Received-Date: Tue, 04 Mar 2008 12:22:14 -0000

------=_Part_284_33485976.1204633325210
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

 >Im not having much joy testing the eltorito support ATM.

>Ive made the image using grub-mkimage, then used cat to merge the
cdboot.img with the core file generated >using grub-mkimage, and generated
an iso with this file but when trying to boot it the following is displayed
..

 >http://s175.photobucket.com/albums/w131/Kalamatee/AROS64/?action="">
>Any ideas?

Oops... gmails reply broke the link I was meaning to show... this is the
correct screenshot of what happens..

http://s175.photobucket.com/albums/w131/Kalamatee/AROS64/?action=view&current=x86_64-grub2cd.jpg

As you can see, it attempts to boot (the "welcome to grub" displays) but it
cant find one of the biosdisk funcs.

I created the core image using biosdisk and iso9660 the same as in
grub-mkrescue.

------=_Part_284_33485976.1204633325210
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>
<div>
<div>&gt;Im not having much joy testing the eltorito support ATM.</div>
<div>&nbsp;</div>
<div>&gt;Ive made the image using grub-mkimage, then used cat to merge the cdboot.img with the core file generated &gt;using grub-mkimage, and generated an iso with this file but when trying to boot it the following is displayed ..</div>

<div>&nbsp;</div>
<div>
<div>&gt;<a href="http://s175.photobucket.com/albums/w131/Kalamatee/AROS64/?action=&quot;&quot;&gt;">http://s175.photobucket.com/albums/w131/Kalamatee/AROS64/?action=&quot;&quot;&gt;</a></div>
<div>&gt;Any ideas?</div></div></div></div>
<div>&nbsp;</div>
<div>Oops... gmails reply broke the link I was meaning to show... this is the correct screenshot of what happens..</div>
<div>&nbsp;</div>
<div><a href="http://s175.photobucket.com/albums/w131/Kalamatee/AROS64/?action=view&amp;current=x86_64-grub2cd.jpg">http://s175.photobucket.com/albums/w131/Kalamatee/AROS64/?action=view&amp;current=x86_64-grub2cd.jpg</a></div>

<div>&nbsp;</div>
<div>As you can see, it attempts to boot (the &quot;welcome to grub&quot; displays) but it cant find one of the biosdisk funcs.</div>
<div>&nbsp;</div>
<div>I created the core image using biosdisk and iso9660 the same as in grub-mkrescue.</div>

------=_Part_284_33485976.1204633325210--


