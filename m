Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MccaX-0003nj-Vg
	for mharc-grub-devel@gnu.org; Sun, 16 Aug 2009 06:03:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MccaV-0003nY-8L
	for grub-devel@gnu.org; Sun, 16 Aug 2009 06:03:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MccaP-0003nI-Bf
	for grub-devel@gnu.org; Sun, 16 Aug 2009 06:03:41 -0400
Received: from [199.232.76.173] (port=40213 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MccaP-0003n9-31
	for grub-devel@gnu.org; Sun, 16 Aug 2009 06:03:37 -0400
Received: from rv-out-0708.google.com ([209.85.198.247]:53457)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MccaO-0002I3-HI
	for grub-devel@gnu.org; Sun, 16 Aug 2009 06:03:36 -0400
Received: by rv-out-0708.google.com with SMTP id f25so914688rvb.6
	for <grub-devel@gnu.org>; Sun, 16 Aug 2009 03:03:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=kCucXIO/l/a/24fI1JHf21hhapcBvTAIx2gEct+1h2k=;
	b=TecHE/KgsG6a4ytCWDQLILcfmrNhW+QMZ12gsaEtGI+vdTKjQQxIQbhEA3cjOjwTrj
	jYgL1K46ZiCP0VEILwF3wENO6X3ulQt5dCGO36DgZiFXtgt/74DgYNQ7Iblf4E0q4gyn
	UOha2MfzGFq8YjEsJrxfRkovdvGWz9oD1FUGE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=xJ4GQQk7zBB/UPhm38xEvlVZT+WBKhad7PFOgNAeVI/z2zjgu4ESbopLizWgzsOcl7
	RkdbKoQDCW0zUvbSZLbaxp77xgcGFRR5NDhJUB46GVwkyO3fEaFJvMYFfshLFIfkjiox
	IT6jsf37558CfxQwNPegWk3XWSXheZtb/w81c=
MIME-Version: 1.0
Received: by 10.140.203.3 with SMTP id a3mr1767685rvg.238.1250417013328; Sun, 
	16 Aug 2009 03:03:33 -0700 (PDT)
Date: Sun, 16 Aug 2009 18:03:33 +0800
Message-ID: <ca0f59980908160303w22408389u274716602545cba5@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [GITGRUB] FB driver for OLPC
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
X-List-Received-Date: Sun, 16 Aug 2009 10:03:43 -0000

Hi,

This patch adds fb device for i386-ieee1275 platform, the usage is
quite similar to efi fb.

BTW, openfirmware platforms reserve too little memory so that gfxterm
can't start, I increase the heap size to 8m for now.

The patch can be downloaded at:

http://github.com/bean123/grub/tree/master

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


