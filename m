Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f0hmJ-0007Wz-VY
	for mharc-grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43599)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f0hmD-0007SA-03
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f0hmC-0005oD-0W
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:08 -0400
Received: from mail-it0-x243.google.com ([2607:f8b0:4001:c0b::243]:33102)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f0hmB-0005nx-Re
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:07 -0400
Received: by mail-it0-x243.google.com with SMTP id z143-v6so14798707itc.0
	for <grub-devel@gnu.org>; Mon, 26 Mar 2018 23:08:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=2BtdiKuijzvjik0JZ9i7AG0nlGp/jLQDsFhLkKoQXYc=;
	b=hNOT/mWijxnNHXrpOYjKHBK8XJcYUKiKaApYMCvdxP5eduDMXT4oeodpIb1U3oYEWV
	Y/v6AFyYujW8RmzXVtmVC843ugmnzMSJMZXCg/61Qil7iQ4GzHYtSUsZJCdF0B6Iwu1l
	Se6vczxMQPYVzqxydnAixVF8e3UlFkBQ4Qw4l29+xuZwS4Y49bNJfGevB6KnfDRmHVtK
	olA+lbkNclg8sfm4UptIE04MBXnttazdWwmqWtOJ758AH8A04MORVxFQraxhdFXY/t1v
	0L1VfdxA0+pgRF03Dk1gL5Ws/bvWNz6pEyqsFvYPld3Oj/5UvwO8fpGbnnQyjNh3bIKJ
	Mv7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=2BtdiKuijzvjik0JZ9i7AG0nlGp/jLQDsFhLkKoQXYc=;
	b=odpNB1bqtURShDEqykUD3gWag4Sg8yMzg7pjrRxVvJw/s6lEm1mahb8EvJruQ8oLG/
	ilOE/yTT7urrsWcKflw2HfsPSuBMAfJXM77qhvL8cTYpsPfbuUiyiBzee2t8pQvgiNrt
	+EzY9Xc9nQdKxbvJ4zZjMCtAN1sGjLlt9rh95tHhLUaPdrNv9OSCqmcRDWiwgyuEZKRQ
	Jx6sb9C9+9UVJ3yL+hCe09Lnpj9WIeJB0D2gTtic3ts699P1oWrLRbnBINTP7dle+nE3
	HvQMHs6m2xBENH2djc/q2N4DXB+u2LZvv5cdJdnDaQ9jDp2YBjC6KgS+xYJ1hw4Kj09p
	ysDQ==
X-Gm-Message-State: AElRT7HNEPusqFVv4KPMtILKlpR6+dfWWngyQI8uvMJZfD7O6HXRZWnu
	bifWJaqpd9pprrVem40Zej1VHw==
X-Google-Smtp-Source: AG47ELvOywZr6ecPhIE9/Da+2lXsQstsBsQngnvJPQmFNCGkJqmvECOruIsINse9oJ+4aYOVzCVLVg==
X-Received: by 2002:a24:5c0d:: with SMTP id
	q13-v6mr25775232itb.76.1522130886788; 
	Mon, 26 Mar 2018 23:08:06 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	t24sm275493iob.41.2018.03.26.23.08.05 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 26 Mar 2018 23:08:05 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V7 1/4] Centralize guid prints
Date: Mon, 26 Mar 2018 23:07:56 -0700
Message-Id: <17b87951ca252bbaacbdca856c7539a7c9197d53.1522128915.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.3
In-Reply-To: <cover.1522128915.git.nvinson234@gmail.com>
References: <cover.1522128915.git.nvinson234@gmail.com>
In-Reply-To: <cover.1522128915.git.nvinson234@gmail.com>
References: <cover.1522128915.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::243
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
X-List-Received-Date: Tue, 27 Mar 2018 06:08:14 -0000

Define print_gpt_guid(), so there is a central function for printing
GUID strings.  This change is a precursor for later patches which rely
on this logic.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
---
 util/grub-probe.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/util/grub-probe.c b/util/grub-probe.c
index 8ac527d2f..21cb80fbe 100644
--- a/util/grub-probe.c
+++ b/util/grub-probe.c
@@ -129,6 +129,20 @@ get_targets_string (void)
   return str;
 }
 
+static int
+print_gpt_guid (grub_gpt_part_guid_t guid)
+{
+  guid.data1 = grub_le_to_cpu32 (guid.data1);
+  guid.data2 = grub_le_to_cpu16 (guid.data2);
+  guid.data3 = grub_le_to_cpu16 (guid.data3);
+
+  return grub_printf ("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
+		      guid.data1, guid.data2, guid.data3, guid.data4[0],
+		      guid.data4[1], guid.data4[2], guid.data4[3],
+		      guid.data4[4], guid.data4[5], guid.data4[6],
+		      guid.data4[7]);
+}
+
 static void
 do_print (const char *x, void *data)
 {
@@ -641,21 +655,7 @@ probe (const char *path, char **device_names, char delim)
 
               if (grub_disk_read (dev->disk, p->offset, p->index,
                                   sizeof (gptdata), &gptdata) == 0)
-                {
-                  grub_gpt_part_type_t gpttype;
-                  gpttype.data1 = grub_le_to_cpu32 (gptdata.type.data1);
-                  gpttype.data2 = grub_le_to_cpu16 (gptdata.type.data2);
-                  gpttype.data3 = grub_le_to_cpu16 (gptdata.type.data3);
-                  grub_memcpy (gpttype.data4, gptdata.type.data4, 8);
-
-                  grub_printf ("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
-                               gpttype.data1, gpttype.data2,
-                               gpttype.data3, gpttype.data4[0], 
-                               gpttype.data4[1], gpttype.data4[2],
-                               gpttype.data4[3], gpttype.data4[4],
-                               gpttype.data4[5], gpttype.data4[6],
-                               gpttype.data4[7]);
-                }
+		print_gpt_guid(gptdata.type);
               dev->disk->partition = p;
             }
           putchar (delim);
-- 
2.16.3


