Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kAqX1-0006dy-Pn
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2020 04:11:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60928)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kAqWz-0006YV-ND
 for grub-devel@gnu.org; Wed, 26 Aug 2020 04:11:41 -0400
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:46405)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kAqWx-0005O0-QE
 for grub-devel@gnu.org; Wed, 26 Aug 2020 04:11:41 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 2C041245;
 Wed, 26 Aug 2020 04:11:38 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Wed, 26 Aug 2020 04:11:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=s2QlTUysvkkSgH/DJqaezmcGnxj
 /GrGn9LztGDhsVPM=; b=V798AN9A0SdfltssHBte/XATv7fwBo1DLguIetJqtNc
 RkFc6Ldytymo9RVF1qem0SuKp5fYRdkHAldNA2j32VTtK8p+NPVC1y9+SQ9oaytw
 3RH0fNXxSAeDAkHEbTkTv1VpPWXpm90UkJOnmAzqwIUg6zrxz4eINfh1IzcoBpEU
 fagW2GPspi/k5z9DqAXEYXcnb77mT4JE3p/R2JGcuEwiGWHn5WtMQHMbQdoc4q8i
 hRxt/cfBXLtcjV+RnE2pkaHfnvHuUS1S531SsqaRtn1PNGibCEGADLY/qQo0QJGA
 2zA71/kIFdCnrN5nTFTX40RV2CEtB8op9gEZc1q5gqQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=s2QlTU
 ysvkkSgH/DJqaezmcGnxj/GrGn9LztGDhsVPM=; b=rVMfiwnx75Vx5e/feb6c8c
 xBOtCNAE+vf7NuMBLcs19Qp523RUY42US/jzKSHfVGF7jQRIA1nPM9IqvIcMnBsz
 AIUSSE4BWn6MaAEYvjV3onLLgMo4NUXMgT1PpO390gfAQRuEB1dC/+DkuyG4dcNo
 fNbM5DcIrqwX8X4Zc/4FhI/oTXRhHKEBQyz6he3q5mdOvSAIFL7InxK/I0zzZUKJ
 cZ23pot0seLp8ojuCgDBYs1aLekTr208wSJidK4PZvzaG/hpicxUcx/kZAl2lOCI
 HI6Kir7UatVlDacWuK+NVMKr+HkoanSjeM/J3y6BfHRl5dLUjVRTKOjTyBuFRQKA
 ==
X-ME-Sender: <xms:ORlGX0MHCvQGcej2ORpKnZ8-VA7SWACurEt_1tTFo8d342QDIBkzVg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedruddvvddgtdduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepkeelrdduvddrfeekrddvfeeinecuvehluhhsthgvrhfuihiivgepvdenucfrrg
 hrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:ORlGX69lhf4_fEh4Rq56unznG1vzy3HsRPLisE0qWXEDFiL3KmMS_Q>
 <xmx:ORlGX7Td2668W0cg-teRkYuKLEBzQJm9tdZQ3wr3PBqjfpZxm8nsSQ>
 <xmx:ORlGX8uJoLsbZ2K-4_OLnPTkS1jg2XG4hBmtFnkK-w8VhE-d2l41qw>
 <xmx:ORlGX0l9WxjQW2vYU7utudUHJpyEDZCNHigJEqfngsPoGkonYDjcPQ>
Received: from vm-mail.pks.im (x590c26ec.dyn.telefonica.de [89.12.38.236])
 by mail.messagingengine.com (Postfix) with ESMTPA id D66633280064;
 Wed, 26 Aug 2020 04:11:36 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id d24bb539
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 26 Aug 2020 08:11:36 +0000 (UTC)
Date: Wed, 26 Aug 2020 10:13:34 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Denis GNUtoo Carikli <GNUtoo@cyberdimension.org>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v2 3/9] luks2: Fix use of incorrect index and some error
 messages
Message-ID: <f8da5b4b47c34a1aff9c827511f53d5ac27732a9.1598429170.git.ps@pks.im>
References: <cover.1598179677.git.ps@pks.im> <cover.1598429170.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="VS++wcV0S1rZb1Fb"
Content-Disposition: inline
In-Reply-To: <cover.1598429170.git.ps@pks.im>
Received-SPF: pass client-ip=64.147.123.24; envelope-from=ps@pks.im;
 helo=wout1-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/26 03:16:08
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 26 Aug 2020 08:11:42 -0000


--VS++wcV0S1rZb1Fb
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Glenn Washburn <development@efficientek.com>

Signed-off-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 35 ++++++++++++++++++-----------------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index e3ff7c83d..c4c6ac90c 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -255,54 +255,55 @@ luks2_parse_digest (grub_luks2_digest_t *out, const g=
rub_json_t *digest)
=20
 static grub_err_t
 luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t *d, grub_l=
uks2_segment_t *s,
-		   const grub_json_t *root, grub_size_t i)
+		   const grub_json_t *root, grub_size_t keyslot_idx)
 {
   grub_json_t keyslots, keyslot, digests, digest, segments, segment;
-  grub_size_t j, size;
-  grub_uint64_t idx;
+  grub_size_t i, size;
+  grub_uint64_t keyslot_key, digest_key, segment_key;
=20
   /* Get nth keyslot */
   if (grub_json_getvalue (&keyslots, root, "keyslots") ||
-      grub_json_getchild (&keyslot, &keyslots, i) ||
-      grub_json_getuint64 (&idx, &keyslot, NULL) ||
+      grub_json_getchild (&keyslot, &keyslots, keyslot_idx) ||
+      grub_json_getuint64 (&keyslot_key, &keyslot, NULL) ||
       grub_json_getchild (&keyslot, &keyslot, 0) ||
       luks2_parse_keyslot (k, &keyslot))
-    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse keyslot %"P=
RIuGRUB_SIZE, i);
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse keyslot ind=
ex %"PRIuGRUB_SIZE, keyslot_idx);
=20
   /* Get digest that matches the keyslot. */
   if (grub_json_getvalue (&digests, root, "digests") ||
       grub_json_getsize (&size, &digests))
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not get digests");
-  for (j =3D 0; j < size; j++)
+  for (i =3D 0; i < size; i++)
     {
       if (grub_json_getchild (&digest, &digests, i) ||
+	  grub_json_getuint64 (&digest_key, &digest, NULL) ||
           grub_json_getchild (&digest, &digest, 0) ||
           luks2_parse_digest (d, &digest))
-	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse digest %"PRIuG=
RUB_SIZE, i);
+	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse digest index %=
"PRIuGRUB_SIZE, i);
=20
-      if ((d->keyslots & (1 << idx)))
+      if ((d->keyslots & (1 << keyslot_key)))
 	break;
     }
-  if (j =3D=3D size)
-      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for keyslot %=
"PRIuGRUB_SIZE);
+  if (i =3D=3D size)
+      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for keyslot \=
"%"PRIuGRUB_UINT64_T"\"", keyslot_key);
=20
   /* Get segment that matches the digest. */
   if (grub_json_getvalue (&segments, root, "segments") ||
       grub_json_getsize (&size, &segments))
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not get segments");
-  for (j =3D 0; j < size; j++)
+  for (i =3D 0; i < size; i++)
     {
       if (grub_json_getchild (&segment, &segments, i) ||
-	  grub_json_getuint64 (&idx, &segment, NULL) ||
+	  grub_json_getuint64 (&segment_key, &segment, NULL) ||
 	  grub_json_getchild (&segment, &segment, 0) ||
           luks2_parse_segment (s, &segment))
-	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse segment %"PRIu=
GRUB_SIZE, i);
+	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse segment index =
%"PRIuGRUB_SIZE, i);
=20
-      if ((d->segments & (1 << idx)))
+      if ((d->segments & (1 << segment_key)))
 	break;
     }
-  if (j =3D=3D size)
-    return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No segment for digest %"P=
RIuGRUB_SIZE);
+  if (i =3D=3D size)
+    return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No segment for digest \"%=
"PRIuGRUB_UINT64_T"\"", digest_key);
=20
   return GRUB_ERR_NONE;
 }
--=20
2.28.0


--VS++wcV0S1rZb1Fb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl9GGa0ACgkQVbJhu7ck
PpQbNg//b4uoYnbRNanArPSu7jtIIq30dd7Xx4q0BWFpuKprWZ+Dlvd8RH4Zh0Qt
sMCVH4lwfSQd5WEKJVwPTzrCNvg937Qv/MR3FTIUGu5Ua65qDo71ZyNrjrq7U8f1
v7oK0EpOWFidIfQZQYAAmN4bZitrly8rmwjwnLVmwwok2j/kiGdOhrep8GrrjarK
92R1xaryJryc9A0WNdfw4VB2AXiDkFykgsxUI1j1WH0i8oNrkzdrHZeor/1GU8pV
E2sYbCxodVI40mbnDkR7qIVS1zgo4isCa/Dcu3zwI069zHLh6K89MVVDkPWZvpli
2ONMrH3RzAO+O+hlruSA9n0/rCe8NALHdo6Xo3rVTk2auqAFDiqxipENUBl2Sp81
+yi0TKUkyppoqdH7wqb+DnPJycbhct5+Nb3zv0bj5YMFYAHkFbd1KLkQ35apWt6d
BsP767tl8hbVf9wTiiYyxJ6wkTjqONoZ4HtBXCwXZ+Adrzfw4MRG4ODB4dhxk53q
DtNTMN7EiaqvLjiK62uLAtguhlaiKGKCdME5lfabXWHiKpacMjX1VqI/j4zqfDjp
Md3jwRQ38MtdzN1T+FjOdfoXkmCb7P9WUhM4ZXT3zrqsO+GNmqsdNuWF9gbQHArS
aU93bbdBHJXivBk4oP8j91O8Sb8zTXulaEFRdoT1yAxHNnTCqGc=
=mYCf
-----END PGP SIGNATURE-----

--VS++wcV0S1rZb1Fb--

