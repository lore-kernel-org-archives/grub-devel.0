Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jBk50-0004zC-Tj
	for mharc-grub-devel@gnu.org; Tue, 10 Mar 2020 14:58:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55386)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jBk4y-0004xc-2Q
 for grub-devel@gnu.org; Tue, 10 Mar 2020 14:58:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jBk4x-0006Q6-1N
 for grub-devel@gnu.org; Tue, 10 Mar 2020 14:58:11 -0400
Received: from out3-smtp.messagingengine.com ([66.111.4.27]:50455)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jBk4w-0006Bn-Sx
 for grub-devel@gnu.org; Tue, 10 Mar 2020 14:58:10 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 880902219C;
 Tue, 10 Mar 2020 14:58:09 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Tue, 10 Mar 2020 14:58:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=we4ijU5FMcWKH
 Pjl9haJyEs9UjnLL7D0oD9kpWOEq3M=; b=Tp+0vnedzQKYQ39jVvqrRytNec7LG
 IANymxJZ9fA3bCFCeZZgnOvWxOLexDlzvD0x7EpXx1HCukPa06wyIMPX4jMLrjCh
 RT1rF9P5DBn2L8ImNLA0BSllTraFVjTSUnL9F5gXQPssruYwfVCFIF7jB0VDonNp
 rD7Pj4LRqrlVQtIshC3HvuNsUQ7xNykudP/0r/9mFXBack6Gu9MJw8KyAW4lIXG3
 m77YIXYL0uIgpJi86640hrTOSJ4VAUDv4mUZfGrtmz8u7nH8ygqNB350jC8ijgMW
 WvclKGTxqekTLLU+k+bH+EEg8hf0h/HF+uH9MPoCs0EPsDojQRQq7Q2wA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=we4ijU5FMcWKHPjl9haJyEs9UjnLL7D0oD9kpWOEq3M=; b=TEn8wMAG
 qGawSt61fAk4Y/CrS4ZldeCekOqOhy2kC+ajYcgyDYQK4Xxxbf/XSWeCLIOEsMiO
 Ks9x5fLmHAKPaLjLCnglWKdK2lv0rrGqLuRktXIcrp/Fw7Iu+kg13VKNwjKYQekB
 J5qmKP2rBzBsOWRsFp+x1uFlXa5Po6bDYekMPuJFQWkJOdkzkLh9K5y767GTfi7i
 9oqE9l7u/AwZ/2jFHyaNz3g1FAbiaCQsJzlwEqMC9XCG0dqKJ306CSxHytlmQP7b
 AoHkiO95ouWQOel+NwQumWVqr0/8V/ZQs+J/CxJJF3bZL4CmEjJlc2qHs8eRqShT
 9ypXHTIg4ySTEw==
X-ME-Sender: <xms:QeNnXuNVWcwjlsUtfg1nC8r_uKicNMC1nLiUVGGB2OPsUWLqrsHqCQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedruddvtddgudduudcutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpefhvffufffkofgjfhgggfestdekredtredttdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeekledrud
 dvrddvheegrddvheenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhl
 fhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:QeNnXretDNrReg0QrEvyRlyVk7snOD376GbDQ0btf4Li6b35wzeRKg>
 <xmx:QeNnXgGInBVsT-ebkOrS3SGYdkkw8Xsj_E-JqdhB_EhNUq-dhpsrfw>
 <xmx:QeNnXk5aOfqUvPWmcNo-kyfEXGnzZosICMdS7TE3Nd0xenJe1fAmHg>
 <xmx:QeNnXsieklugm-p72Wr2L2MFl6LtfzIzGlde987vNhKT85rMQEaCsw>
Received: from vm-mail (x590cfe19.dyn.telefonica.de [89.12.254.25])
 by mail.messagingengine.com (Postfix) with ESMTPA id 581F530612AF;
 Tue, 10 Mar 2020 14:58:08 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail (OpenSMTPD) with ESMTPSA id a7efd621
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Tue, 10 Mar 2020 18:58:03 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Leif Lindholm <leif@nuviainc.com>, agraf@csgraf.de, pjones@redhat.com,
 mjg59@google.com, phcoder@gmail.com, Milan Broz <gmazyland@gmail.com>
Subject: [PATCH v3 2/5] types.h: add UINT-related macros needed for Argon2
Date: Tue, 10 Mar 2020 19:58:29 +0100
Message-Id: <724713a8b7e33b8ea3869888c9f1651d1c5dbb9d.1583866610.git.ps@pks.im>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1583866610.git.ps@pks.im>
References: <cover.1583866610.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.27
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
X-List-Received-Date: Tue, 10 Mar 2020 18:58:13 -0000

For the upcoming import of the Argon2 library, we need the macros
GRUB_UINT32_MAX, GRUB_UINT32_C and GRUB_UINT64_C. Add them as a
preparatory step.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 include/grub/types.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/grub/types.h b/include/grub/types.h
index 035a4b528..1e1463bea 100644
--- a/include/grub/types.h
+++ b/include/grub/types.h
@@ -137,6 +137,7 @@ typedef grub_int32_t	grub_ssize_t;
 #define GRUB_SHRT_MAX 0x7fff
 #define GRUB_SHRT_MIN (-GRUB_SHRT_MAX - 1)
 #define GRUB_UINT_MAX 4294967295U
+#define GRUB_UINT32_MAX 4294967295U
 #define GRUB_INT_MAX 0x7fffffff
 #define GRUB_INT_MIN (-GRUB_INT_MAX - 1)
 #define GRUB_INT32_MAX 2147483647
@@ -151,6 +152,13 @@ typedef grub_int32_t	grub_ssize_t;
 #endif
 # define GRUB_LONG_MIN (-GRUB_LONG_MAX - 1)
 
+#define GRUB_UINT32_C(x) x ## U
+#if GRUB_ULONG_MAX >> 31 >> 31 >> 1 == 1
+# define GRUB_UINT64_C(x) x##UL
+#else
+# define GRUB_UINT64_C(x) x##ULL
+#endif
+
 typedef grub_uint64_t grub_properly_aligned_t;
 
 #define GRUB_PROPERLY_ALIGNED_ARRAY(name, size) grub_properly_aligned_t name[((size) + sizeof (grub_properly_aligned_t) - 1) / sizeof (grub_properly_aligned_t)]
-- 
2.25.1


