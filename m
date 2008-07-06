Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFaKe-00057o-Oj
	for mharc-grub-devel@gnu.org; Sun, 06 Jul 2008 15:55:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFaKd-00057h-7H
	for grub-devel@gnu.org; Sun, 06 Jul 2008 15:55:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFaKb-00057S-Bm
	for grub-devel@gnu.org; Sun, 06 Jul 2008 15:55:34 -0400
Received: from [199.232.76.173] (port=58035 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFaKb-00057K-96
	for grub-devel@gnu.org; Sun, 06 Jul 2008 15:55:33 -0400
Received: from wf-out-1314.google.com ([209.85.200.174]:51636)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jago25@gmail.com>) id 1KFaKa-000145-UG
	for grub-devel@gnu.org; Sun, 06 Jul 2008 15:55:33 -0400
Received: by wf-out-1314.google.com with SMTP id 28so1836299wfc.24
	for <grub-devel@gnu.org>; Sun, 06 Jul 2008 12:55:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=ObN8FlmWFwGGDhFY1Fk+86DLurLTxUXUviu39vB+nCw=;
	b=fpNSyUXgKLuGtliwv8uma7c++TLXiO6Xbdd9jG8SD3aO5YnllR6PhKB+xJKGSnv1Vi
	3x1FQ3Xzxgd5bn/I7Hnv3+Yu+B73bRvnd6g9c9l18BCYUUcWrGJZvc2VJrgmS8T7E1pC
	4ck83DVhbLa2bLbl8Hpl9Db0IDRt6oom4Fcq4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=Hr3yGvU4Z8kN3LOmoqoYKf0ldPk4RCt5rysDCDyP9HG8BVceo8WxlAqEXJPb+GdLeA
	L6HzXxtFmmqkTQtHAVYOCnPZLsazoij/9DRaSLDqhxHnUMW5UgoYo1+Nn04d8YMYE577
	btKpJ2vawA9MmiidsCzh7v8EBFMvcJAc5VdP4=
Received: by 10.142.213.9 with SMTP id l9mr1024433wfg.2.1215374130552;
	Sun, 06 Jul 2008 12:55:30 -0700 (PDT)
Received: by 10.143.37.6 with HTTP; Sun, 6 Jul 2008 12:55:21 -0700 (PDT)
Message-ID: <cad70e530807061255l60598bd1q7ff00bcd51603952@mail.gmail.com>
Date: Sun, 6 Jul 2008 19:55:21 +0000
From: "Jago Pearce" <jago25@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Idea: Single-time setting change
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
X-List-Received-Date: Sun, 06 Jul 2008 19:55:35 -0000

Simply add an option to so that the
default boot can be changed to something, but then changes back to it\'s
original setting after that boot.

This way I can create an option of
`Reboot into Windows`, walk away for a coffee and find it sitting in Windows or
other o/s ready for me.

Unless perhaps there is already a way to do this?


