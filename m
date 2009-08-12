Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbHvV-0005TE-Kd
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 13:47:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbHvT-0005SG-CN
	for grub-devel@gnu.org; Wed, 12 Aug 2009 13:47:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbHvO-0005QJ-KM
	for grub-devel@gnu.org; Wed, 12 Aug 2009 13:47:50 -0400
Received: from [199.232.76.173] (port=53729 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbHvO-0005QC-8n
	for grub-devel@gnu.org; Wed, 12 Aug 2009 13:47:46 -0400
Received: from mail-pz0-f197.google.com ([209.85.222.197]:65442)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MbHvM-0000XQ-3a
	for grub-devel@gnu.org; Wed, 12 Aug 2009 13:47:45 -0400
Received: by pzk35 with SMTP id 35so135149pzk.24
	for <grub-devel@gnu.org>; Wed, 12 Aug 2009 10:47:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=ALNyoIWyl7zFcb4R+KoZYFoePMGols8EL2RuitsGdNI=;
	b=F8DaW3K7TrlT3Dq2ECtubJ/KJ41YkQIsfPpGLZ4RqEnyQw8JZcDn3ErHwC7mlwY8+F
	Tmsv9/RzSNU4af4CJhk2BlH1FBjFT3Qre2j1tdmTltR2F3T4pYucGezG2UpgfMqEpMXU
	cUTUfRyl0HYm3v89fZxqmMystD58NYnyQvpZM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	b=Qwcql9eX+5ZevmEeUgONd9yPAdv3z1Yk+8hiQZdK0DD9JTLKgOvmddKmqYGv+h3HT4
	LoccVWEqvR8++tGRPULnNa2bRL3+zQyC/9SZDfPr9KRchgl4t0UUlK5IIGwma4Hskmde
	XYs9JCwL6Dm7INPLG0liXqQZGj4BlbtPHfcBk=
Received: by 10.114.26.7 with SMTP id 7mr247525waz.157.1250099251202;
	Wed, 12 Aug 2009 10:47:31 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.41.63])
	by mx.google.com with ESMTPS id m34sm13007765waf.57.2009.08.12.10.47.29
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 12 Aug 2009 10:47:30 -0700 (PDT)
Date: Wed, 12 Aug 2009 23:12:14 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090812231214.2f6ecac3@shiva.selfip.org>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.16.1; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Is it possible to boot Syslinux com32 module from grub2 ?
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
X-List-Received-Date: Wed, 12 Aug 2009 17:47:51 -0000

Hello list,

HDT (Hardware Detection Tool) is a Syslinux com32 module designed to display low-level information for any x86 compatible system. 

HDT runs directly on the SYSLINUX bootloader. So it doesn't need to boot first into an operating system like DOS, linux or Windows.

Is it possible to load this module through grub2 ?

Thanks


