Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I3egX-0001am-HG
	for mharc-grub-devel@gnu.org; Wed, 27 Jun 2007 17:04:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I3egW-0001ZW-F6
	for grub-devel@gnu.org; Wed, 27 Jun 2007 17:04:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I3egU-0001Xr-Ud
	for grub-devel@gnu.org; Wed, 27 Jun 2007 17:04:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I3egU-0001Xk-QT
	for grub-devel@gnu.org; Wed, 27 Jun 2007 17:04:18 -0400
Received: from ik-out-1112.google.com ([66.249.90.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1I3egU-0002ku-9s
	for grub-devel@gnu.org; Wed, 27 Jun 2007 17:04:18 -0400
Received: by ik-out-1112.google.com with SMTP id c29so405385ika
	for <grub-devel@gnu.org>; Wed, 27 Jun 2007 14:04:17 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=Ncfft3sgPrx5tn/S7F0FFZ65hN85kTv01ju0RtMTE9UcRBiaxvpRKN3F8vD5nUky9GGyeegazo4dflpS8q9pVzo4de1XJzEQgfANnV/eofGnBJaLvoVPXFp/uq4t44Wcc5s109vtG9prK4XiSTSLcjrDBmSTv0eu5fblioTp9SU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=QD/806QKRJHH5jMaH+gWbvUtz44BJOgj/Ay1EIzaRINYGVJGYdnyxnCmfE16U9bC8eMTML42H1BWNKtTSvi4WLj4AtlXvS/ylmSjVZw+n9pjFLnCXxTij/YEzFlDo+ohKAcbQ+YLG4+ERrzJLejnJZT9S/ewdRR5uGoe45xETJU=
Received: by 10.78.193.5 with SMTP id q5mr549532huf.1182978257230;
	Wed, 27 Jun 2007 14:04:17 -0700 (PDT)
Received: by 10.78.90.10 with HTTP; Wed, 27 Jun 2007 14:04:17 -0700 (PDT)
Message-ID: <511f47f50706271404n38b6465av2f05fd67c3d35884@mail.gmail.com>
Date: Thu, 28 Jun 2007 02:34:17 +0530
From: shirish <shirishag75@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: GRUB 2 does not show new kernel :( (SOLVED), finally :)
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
X-List-Received-Date: Wed, 27 Jun 2007 21:04:20 -0000

Hi all,
      Mr. Bean very thankful to you. I just did the following :-

### BEGIN /etc/grub.d/00_header ###
set default=0
set timeout=100
set root=(hd1,1)

### END /etc/grub.d/00_header ###

### BEGIN /etc/grub.d/10_hurd ###
### END /etc/grub.d/10_hurd ###

### BEGIN /etc/grub.d/10_linux ###
menuentry "Debian GNU/Linux, linux 2.6.22-7-generic" {
	linux	(hd0,1)/boot/vmlinuz-2.6.22-7-generic root=/dev/sdb1 ro
	initrd	(hd0,1)/boot/initrd.img-2.6.22-7-generic
}
menuentry "Debian GNU/Linux, linux 2.6.22-7-generic (single-user mode)" {
	linux	(hd0,1)/boot/vmlinuz-2.6.22-7-generic root=/dev/sdb1 ro single
	initrd	(hd0,1)/boot/initrd.img-2.6.22-7-generic
}
menuentry "Debian GNU/Linux, linux 2.6.22-6-generic" {
	linux	(hd0,1)/boot/vmlinuz-2.6.22-6-generic root=/dev/sdb1 ro
	initrd	(hd0,1)/boot/initrd.img-2.6.22-6-generic
}
menuentry "Debian GNU/Linux, linux 2.6.22-6-generic (single-user mode)" {
	linux	(hd0,1)/boot/vmlinuz-2.6.22-6-generic root=/dev/sdb1 ro single
	initrd	(hd0,1)/boot/initrd.img-2.6.22-6-generic
}
### END /etc/grub.d/10_linux ###

### BEGIN /etc/grub.d/20_memtest86+ ###
menuentry "Memory test (memtest86+)" {
	linux	(hd0,1)/boot/memtest86+.bin
}
### END /etc/grub.d/20_memtest86+ ###

Just changed the hdd from (hd1,1) to (hd0,1) and things are cool. Of course
don't have the niceties of graphical stuff but can live without it :)

-- 
          Shirish Agarwal
  This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/

065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17


