Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j4q80-00026R-5h
	for mharc-grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45784)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1j4q7w-00020n-Cy
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1j4q7v-0007G7-8w
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:44 -0500
Received: from wout3-smtp.messagingengine.com ([64.147.123.19]:48543)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1j4q7v-0007Fl-0S
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:43 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id BA8355D6;
 Thu, 20 Feb 2020 13:00:41 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Thu, 20 Feb 2020 13:00:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=mgxgoxMSpmIfW
 p7RsQ+onN0hqbC92+Yv6mKyzsxcLK0=; b=aN/prWi4wXg43NCxMll9bZSTZikEF
 I/mNKY5hQFPkPEGlpYsc1/SCoEHftZeqaXb3tnbAkIbHZPgvzPSzxnDC+7MhGsXR
 KmvHW85FaJaeo7xmoMQnQ+QNIYr3iJ2YtYGp8WitDa/tb5I1EuAp95r+mbo13BVU
 LUBCN3q5lMQpD90WW9x/0nFVo1fVBNX2t8o/2y3JW1D4wYwHpZJQaGO/JmuFKDws
 qp/6yV21KwFNV5sgI21saBWZ8JBN9M/Rnka5Z4SrV+W5tZmAh1feiQ5JHFVcrajk
 m6gd8ptIKi1tlhzEsqzzMAomiqAa75KjpbMcG2NAq8AO+AQdEcti+WCCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=mgxgoxMSpmIfWp7RsQ+onN0hqbC92+Yv6mKyzsxcLK0=; b=gwOQGB/e
 ijJhIGMen2quN/lHUfUvRTvtN6HuLvUebpIuD/JQ3Bcf2TeMorjkb9owJ/eywEEy
 0uKxgoi7LVvPyRYwM5LiHoHnh6pWfKZS9AXns3HgxZFoEKQZ8smSB30zncYaawaM
 EUjgKnQyyGj+V96YKNQAsHuuvctiVUt8pU3BBn3ihbQR2aYJBblXJEmhXNIoSi1W
 TjHPAWCjlJ2CcDEyWGzWrB7IsQPXzlO1EMce8x97dH3CIAlYMA/eBkRl3tFuMa6G
 qyGm9+Pf1dwbxtYiRSyiucbB6whXRhSGQ4yj3As4G+kL6oawb5DAZqPERIzdWmmM
 2vA+pNEEXTurKg==
X-ME-Sender: <xms:SclOXvzPVtUaaMaY6xtrggVxyVQDpNxKtD6Wj6af1yE2ZzyhrXrK1Q>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrkedvgddutdelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeekrdehhe
 drvddvrddujeenucevlhhushhtvghrufhiiigvpeefnecurfgrrhgrmhepmhgrihhlfhhr
 ohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:SclOXlx-jTiXDWI1UgAtAQHG5ceA_qBR1Xamiwt16iINcKWbKepA2w>
 <xmx:SclOXk20sxYbItyEXwXrEZiex0fD5GtzSH-YSvy8V51T7ZqkGQ7VuA>
 <xmx:SclOXjqG-P1FbXPfbX6JIAv8omWSEXvupM2WcQlj_oSF7cAvUwy86Q>
 <xmx:SclOXhy3Q_VQisbj2afo_yAIKVgFz67Jh1gDRAttUiTG3DdcRwYhEw>
Received: from vm-mail (x4e371611.dyn.telefonica.de [78.55.22.17])
 by mail.messagingengine.com (Postfix) with ESMTPA id 4A6753280066;
 Thu, 20 Feb 2020 13:00:40 -0500 (EST)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 709cfd8c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 20 Feb 2020 18:00:39 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 gmazyland@gmail.com, leif@nuviainc.com, agraf@csgraf.de, pjones@redhat.com,
 mjg59@google.com, phcoder@gmail.com
Subject: [PATCH v2 5/6] luks2: Discern Argon2i and Argon2id
Date: Thu, 20 Feb 2020 19:00:53 +0100
Message-Id: <89abe827be793655d479af96bf5733a770e958f5.1582221462.git.ps@pks.im>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1582221462.git.ps@pks.im>
References: <cover.1580998938.git.ps@pks.im> <cover.1582221462.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.19
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 Feb 2020 18:00:45 -0000

While GRUB is already able to parse both Argon2i and Argon2id parameters
from the LUKS2 header, it doesn't discern both types. This commit
introduces a new KDF type for Argon2id and sets up the parsed KDF's type
accordingly.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 65c4f0aac..767631198 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -40,6 +40,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
 enum grub_luks2_kdf_type
 {
   LUKS2_KDF_TYPE_ARGON2I,
+  LUKS2_KDF_TYPE_ARGON2ID,
   LUKS2_KDF_TYPE_PBKDF2
 };
 typedef enum grub_luks2_kdf_type grub_luks2_kdf_type_t;
@@ -90,7 +91,7 @@ struct grub_luks2_keyslot
 	grub_int64_t time;
 	grub_int64_t memory;
 	grub_int64_t cpus;
-      } argon2i;
+      } argon2;
       struct
       {
 	const char   *hash;
@@ -158,10 +159,11 @@ luks2_parse_keyslot (grub_luks2_keyslot_t *out, const grub_json_t *keyslot)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing or invalid KDF");
   else if (!grub_strcmp (type, "argon2i") || !grub_strcmp (type, "argon2id"))
     {
-      out->kdf.type = LUKS2_KDF_TYPE_ARGON2I;
-      if (grub_json_getint64 (&out->kdf.u.argon2i.time, &kdf, "time") ||
-	  grub_json_getint64 (&out->kdf.u.argon2i.memory, &kdf, "memory") ||
-	  grub_json_getint64 (&out->kdf.u.argon2i.cpus, &kdf, "cpus"))
+      out->kdf.type = !grub_strcmp (type, "argon2i")
+		      ? LUKS2_KDF_TYPE_ARGON2I : LUKS2_KDF_TYPE_ARGON2ID;
+      if (grub_json_getint64 (&out->kdf.u.argon2.time, &kdf, "time") ||
+	  grub_json_getint64 (&out->kdf.u.argon2.memory, &kdf, "memory") ||
+	  grub_json_getint64 (&out->kdf.u.argon2.cpus, &kdf, "cpus"))
 	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing Argon2i parameters");
     }
   else if (!grub_strcmp (type, "pbkdf2"))
@@ -432,6 +434,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
   switch (k->kdf.type)
     {
       case LUKS2_KDF_TYPE_ARGON2I:
+      case LUKS2_KDF_TYPE_ARGON2ID:
 	ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "Argon2 not supported");
 	goto err;
       case LUKS2_KDF_TYPE_PBKDF2:
-- 
2.25.1


