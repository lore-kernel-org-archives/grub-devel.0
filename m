Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R0uf0-000485-9W
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2011 08:21:50 -0400
Received: from eggs.gnu.org ([140.186.70.92]:37180)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1R0ueu-00046w-Rf
	for grub-devel@gnu.org; Tue, 06 Sep 2011 08:21:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1R0uet-0000U2-UQ
	for grub-devel@gnu.org; Tue, 06 Sep 2011 08:21:44 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:59090)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1R0uet-0000TW-Qs
	for grub-devel@gnu.org; Tue, 06 Sep 2011 08:21:43 -0400
Received: by gyf1 with SMTP id 1so2544541gyf.0
	for <grub-devel@gnu.org>; Tue, 06 Sep 2011 05:21:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=aOUczvDoazoRlHI9ogFO898kI27306IiY980pTx0I1M=;
	b=Vr5BY7PXzGKIbOiSpcegU7LbIE2lnB4Or3lj4QwErzWDYE9KPiR+sLNXYKIPfmCr4c
	h/u5QSq4Y+jOsK0kLezEsYbgmtz/tggzjjPqdPA4UbmoCVTqjZWxV8Z+hFW8zRAVDN/z
	CWIsPyC5T+rxOsR3sFO+Hgb40Db9OGfdIFrdk=
Received: by 10.68.26.7 with SMTP id h7mr1804496pbg.84.1315311702370;
	Tue, 06 Sep 2011 05:21:42 -0700 (PDT)
Received: from shiva.selfip.org ([122.176.30.116])
	by mx.google.com with ESMTPS id u2sm29398450pbq.9.2011.09.06.05.21.38
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 06 Sep 2011 05:21:41 -0700 (PDT)
Date: Tue, 6 Sep 2011 17:51:36 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: How to call isolinux.bin from grub2 ?
Message-ID: <20110906175136.0c89c188@shiva.selfip.org>
X-Mailer: Claws Mail 3.7.9 (GTK+ 2.24.4; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.160.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 06 Sep 2011 12:21:48 -0000


Hello list,

How can I call isolinux.bin from grub2 ?

TIA

