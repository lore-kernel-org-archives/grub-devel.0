Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bwsfF-0005nC-3W
	for mharc-grub-devel@gnu.org; Wed, 19 Oct 2016 11:20:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36374)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo.caione@gmail.com>) id 1bwsfC-0005lV-P4
	for grub-devel@gnu.org; Wed, 19 Oct 2016 11:20:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <carlo.caione@gmail.com>) id 1bwsf7-0002U8-Px
	for grub-devel@gnu.org; Wed, 19 Oct 2016 11:20:18 -0400
Received: from mail-lf0-x241.google.com ([2a00:1450:4010:c07::241]:34084)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <carlo.caione@gmail.com>)
	id 1bwsf7-0002T9-Ik
	for grub-devel@gnu.org; Wed, 19 Oct 2016 11:20:13 -0400
Received: by mail-lf0-x241.google.com with SMTP id x23so2552161lfi.1
	for <grub-devel@gnu.org>; Wed, 19 Oct 2016 08:20:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:from:to:cc:subject:date:message-id;
	bh=cF7pFh5pV5r+ZC9nJgijKkCIhuN26iQ39+vKuCIuTfc=;
	b=yjMMgTCDB9Pnr8NFAFlOMpTmgjVG3hp3KpQX91Aar2XPm8xvo2TOVdAKtK4USOluze
	Aj4f0Yn9ZElQHcKiodvbAks9cQzf6tKALBqxxcg3bkv24zl62RHoH1dUrvI5/YdJSool
	ZW0vQgf2DL1Jpdf3GVQRgz6iaaZvnjdhfinkiSC8B1IjyhPN/3B15h2KtSXARJFE11DQ
	29VAMg02ORQM3PGzgehc9MD/W1f/lmj6fRzsoJJdPJTynO9VzabzH0SoRThObpCLU8mg
	tK7CfENTj2WgVIDV4E7q8NElovW9lBkpnUmAR3OowepWl7dBfQAzn6Qzls5JnaoF5J8H
	Govg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:sender:from:to:cc:subject:date:message-id;
	bh=cF7pFh5pV5r+ZC9nJgijKkCIhuN26iQ39+vKuCIuTfc=;
	b=PvkH7acQuflcXkwaarYw7USoK3q2jpaff/eSke3/owwoGTm1SNQCBoMbLrlpjIURKR
	49qd9Af0GO5j76H7Hnw/QRBYFIuC3Y0GGVlXuwhSvn7F81Gz6tqwRQ+b5A3N/vAtO7QC
	tYrRdfqjd3q8FuPtG6ruovAi4bB+e7+K8YmVE+8HKP2MPd2ohO2abZLJxptrdQ2JZ7kQ
	HdPTrpb6cWaObHK3U8Nf0kUfYkb01aDxtCl0SSCV0We/LjbYrf2pSMTylzUPAIR/pSVx
	U5o5lW6bBNxJS5b2ECXUEwZ404HZgHWhFj7HgJkJvqzHIWHn16rM04Yy5jAGouH6irkp
	qdsw==
X-Gm-Message-State: AA6/9RkrORA92ia+VPqKTru/IIZXeNgt92ry8ClM7dl1+c9xMTPqb3Oy3bIBYOWezal1Wg==
X-Received: by 10.194.83.166 with SMTP id r6mr4673773wjy.186.1476890410869;
	Wed, 19 Oct 2016 08:20:10 -0700 (PDT)
Received: from localhost.localdomain (2-238-57-164.ip242.fastwebnet.it.
	[2.238.57.164]) by smtp.gmail.com with ESMTPSA id
	wn5sm28188962wjb.42.2016.10.19.08.20.09
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Wed, 19 Oct 2016 08:20:09 -0700 (PDT)
Sender: Carlo Caione <carlo.caione@gmail.com>
From: Carlo Caione <carlo@caione.org>
To: grub-devel@gnu.org,
	linux@endlessm.com
Cc: Carlo Caione <carlo@endlessm.com>
Subject: [PATCH] exfat: Read the contiguous flag from the correct extension
Date: Wed, 19 Oct 2016 17:20:02 +0200
Message-Id: <1476890402-12496-1-git-send-email-carlo@caione.org>
X-Mailer: git-send-email 2.7.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::241
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 Oct 2016 15:20:19 -0000

From: Carlo Caione <carlo@endlessm.com>

dir.is_contiguous flag is being set reading into the wrong struct.
This is causing a fragmented file not to be readable from an exfat
partition since the NoFatChain bit is wrong. Fix this.

Signed-off-by: Carlo Caione <carlo@endlessm.com>
---
 grub-core/fs/fat.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
index d5212c2..dd8850a 100644
--- a/grub-core/fs/fat.c
+++ b/grub-core/fs/fat.c
@@ -684,7 +684,7 @@ grub_fat_iterate_dir_next (grub_disk_t disk, struct grub_fat_data *data,
 		  ctxt->dir.file_size
 		    = grub_cpu_to_le64 (sec.type_specific.stream_extension.file_size);
 		  ctxt->dir.have_stream = 1;
-		  ctxt->dir.is_contiguous = !!(dir.type_specific.stream_extension.flags
+		  ctxt->dir.is_contiguous = !!(sec.type_specific.stream_extension.flags
 					       & grub_cpu_to_le16_compile_time (FLAG_CONTIGUOUS));
 		  break;
 		case 0xc1:
-- 
2.7.4


