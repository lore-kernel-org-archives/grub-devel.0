Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP1ci-0004L3-C1
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 06:19:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34638)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jP1cf-0004IN-NX
 for grub-devel@gnu.org; Thu, 16 Apr 2020 06:19:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jP1ce-0001Ki-NV
 for grub-devel@gnu.org; Thu, 16 Apr 2020 06:19:53 -0400
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:45293)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jP1ce-0001KM-FL
 for grub-devel@gnu.org; Thu, 16 Apr 2020 06:19:52 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 861B071C;
 Thu, 16 Apr 2020 06:19:51 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Thu, 16 Apr 2020 06:19:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=xgV7IzeLou5AzwSM7DBLLKUd8sf
 3/oOK4exl3k3OOPw=; b=r5Ma1dbXRRlY2WmpjVp8HKVECEBRVPSd1zbQb8I3Gh5
 3SoDS3+H7M+QX051ItD96rk3/NsiMUTBqiBYVm/3RyLkedkVRjJ4PM4WlIVfAhaN
 P/kk9rgE45o/ksgWGnlXDz1NbDP8tJusXK7lblKgg2jdCdgFbmwbF80PgtLTCzYR
 mtLau4qTfu+66AGCTuVZ6VgE8hRJKnO8K8dOSppESu2FWu2qTusro552KAb/g23/
 4eq1Ua+heqPBqyCGgmAl3YLkyjOwyeughMpDNeUCG76J3oOe3lVHl48uFIDVRUQ7
 xKsvl7lhwqJgO/9ox9NIzZEg5OiRXRhXXuNl2opifUA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=xgV7Iz
 eLou5AzwSM7DBLLKUd8sf3/oOK4exl3k3OOPw=; b=Hi9UeanarlunBhmpnjV5TH
 QJvE3poy5yIe+hxigF35EOPo2lwXxTBDUKuRv3n7ULGC5axR6xewMksr0syfVFYB
 SabOUtt+xLkgZiu1IUNb2e50YVdYsfAnAk2C21pjuJW8/GI0lvipLxJP53RdFAbn
 qWLnD9Jq4znXnlwp+2BzMWI3N0wQeUeU/SdfpPtNXb0K+bv3BXuEGTUyIxQw3tmo
 zPfsAK+B8kVI+nRr1t3pqmtWnT+bw3wPyYd2DGWWConCs8LWsiq/BhETgpsF3aL8
 IYOm0wVdBSQ5dcm1nvqz6Tpd56cQ+nPhk8/TgsvTB86grjTHW+pXMr0l0hh8AZuw
 ==
X-ME-Sender: <xms:RzGYXs6jw0sc6kaj5g1pf1SmQUbvwIDa1W36d1Xrck0D7PQqMTgzIw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrfeehgddvjecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeejkedrheehrd
 dukeefrdejieenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhlfhhr
 ohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:RzGYXvElg-oUZhYILvgLPaOMoBgJ-nFT_JhoWqGs-JMC8ymLo63Yug>
 <xmx:RzGYXr6X1IrxmMURLseMpyn4ED1KBL2hllOHRf1eDVUqw_b-K4RMIg>
 <xmx:RzGYXqjTTECbx2uAsgRVpBTXwT63P8xhfM3TPU6OZusxGTx3yd0ebg>
 <xmx:RzGYXnVfcv757nsa7EKpbWQRSbiMKl48cYVm0H1FVUM06cKZAah1BA>
Received: from vm-mail.pks.im (x4e37b74c.dyn.telefonica.de [78.55.183.76])
 by mail.messagingengine.com (Postfix) with ESMTPA id AF87A3280067;
 Thu, 16 Apr 2020 06:19:50 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id d42f58d5
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 16 Apr 2020 10:19:49 +0000 (UTC)
Date: Thu, 16 Apr 2020 12:19:48 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH 1/2] json: Update jsmn library to upstream commit 053d3cd
Message-ID: <1930e9b2b0bc56cb13bb13197612260ee3c12503.1587032061.git.ps@pks.im>
References: <cover.1587032061.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="fdj2RfSjLxBAspz7"
Content-Disposition: inline
In-Reply-To: <cover.1587032061.git.ps@pks.im>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.24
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
X-List-Received-Date: Thu, 16 Apr 2020 10:19:54 -0000


--fdj2RfSjLxBAspz7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Update our embedded version of the jsmn library to upstream commit
053d3cd (Merge pull request #175 from pks-t/pks/struct-type,
2020-04-02).

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/lib/json/jsmn.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/grub-core/lib/json/jsmn.h b/grub-core/lib/json/jsmn.h
index b95368a20..3178dcc97 100644
--- a/grub-core/lib/json/jsmn.h
+++ b/grub-core/lib/json/jsmn.h
@@ -66,7 +66,7 @@ enum jsmnerr {
  * start	start position in JSON data string
  * end		end position in JSON data string
  */
-typedef struct {
+typedef struct jsmntok {
   jsmntype_t type;
   int start;
   int end;
@@ -80,7 +80,7 @@ typedef struct {
  * JSON parser. Contains an array of token blocks available. Also stores
  * the string being parsed now and current position in that string.
  */
-typedef struct {
+typedef struct jsmn_parser {
   unsigned int pos;     /* offset in the JSON string */
   unsigned int toknext; /* next token to allocate */
   int toksuper;         /* superior token node, e.g. parent object or arra=
y */
@@ -154,6 +154,9 @@ static int jsmn_parse_primitive(jsmn_parser *parser, co=
nst char *js,
     case ']':
     case '}':
       goto found;
+    default:
+                   /* to quiet a warning from gcc*/
+      break;
     }
     if (js[parser->pos] < 32 || js[parser->pos] >=3D 127) {
       parser->pos =3D start;
--=20
2.26.1


--fdj2RfSjLxBAspz7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl6YMUMACgkQVbJhu7ck
PpQP7BAAoNrApiDrYd0Sw2P43QvQB86jt4xXhaHxHOUeCEelTj0ZnexHnu+aPCbi
UDkd8F8dnlW+VknjLzq0crA0M06at7nUhe2PkN+9rzQZFdOYI3WXiznexwip6RbF
D18a27SSE/iQcHOQNBXtayke6zEccoayEUVWSbhqXyXFb+2mwRunFk2LIEJSalfa
IyAHUi24Vl/XRK6kKZAA3eJ7KVDGjgjxVy6/lQtpl8gyNEXmXq+EixyjpQ3iDiuG
PMhiRrjCEYrkm8ttdXgn4KpDM7864s24gFBRHfeRNUMVv7nW5hLhdPNv+pRWNIec
ge8i1bLL1SjQENzPAbZTm/tZgww78k8+8e7r2VHqwpKCuSAaF9C7rnASZsQ2YxqW
LwklxAVUk3hV/8fczqmGSIdezcUc4v+PhM8e335IrJrEkH+cTLoiX0W/UG+/sUJ7
Zq5J6kKlHitUa2DUeH5b+7KIRFrDENKd7P37qttRWI8AbudSNdxvMfd/XHCHUWfR
l+QKDVbMWQNvQahb3vONNGnVIe+YONaWs8U0hYsnntD2qywTp2BHZy6igaC/dYf9
utn+Lb8CaZfK5P+JVwS3RiwjahDk8R4yJ/NLGVbxq6DLXO567Pto1MH/Ji51oA07
uNeHtVs7sU+yNSt5uguHwrPtDSG4Us//xBRE9Z4NJ8Do+BJwXUg=
=LtDA
-----END PGP SIGNATURE-----

--fdj2RfSjLxBAspz7--

