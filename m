Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gS2A1-0006wt-FW
	for mharc-grub-devel@gnu.org; Wed, 28 Nov 2018 10:53:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42061)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sebmansfeld@yahoo.fr>) id 1gS1oA-0006cc-6K
	for grub-devel@gnu.org; Wed, 28 Nov 2018 10:31:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sebmansfeld@yahoo.fr>) id 1gS1o3-0001mG-H0
	for grub-devel@gnu.org; Wed, 28 Nov 2018 10:31:21 -0500
Received: from sonic304-22.consmr.mail.ir2.yahoo.com ([77.238.179.147]:44665)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sebmansfeld@yahoo.fr>)
	id 1gS1o3-0001fo-2n
	for grub-devel@gnu.org; Wed, 28 Nov 2018 10:31:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.fr; s=s2048;
	t=1543419072; bh=GdOYSkCYBuCgcz9OQLpvn/Mdmha50b1FIU4gLrdGPBk=;
	h=To:From:Subject:Date:From:Subject;
	b=V/DmT3WfYFqO2frbb/HC0bv0Lgudqa8KzmrXb5gPxG5RXUF0BMlmZuDZ/6FrbBRT3aqQ2ql/70iu0lTVwOCNEEiLok6G03nZn9C/YnEeEpBslqW0fqeHUR1avWUBvPWnc9aqaJ3DqmrGVYGn4hi3Ck9OHlR0zdHeoAIM0ocI8vLTEa3PonNeaIfIekLVyk2BdR/c/VMavGB1ERoc6sl7ZTKuXnRDMyzRgKlMoLmsQF78I3EYWIgpcvDgsFHEC4FLMaqEkEilOyXnklbtRyEwzNQ9InYOTuLr0M6YoSOyCTNfuv8lgwH4I4nXBodEHylA09AUlJT+xbhLQ3fjF+aefw==
X-YMail-OSG: 5KnbzMMVM1lac2Kb1eK5NAoLeWauZiEDIL8E4bygpK6A1ijB6a0Lz8cy04DK2cS
	q24ktFR0rqiL9sBy5SglTJhpFmEnbseOLSaG3bE0LRpAe28feVyWQYEY1.YqulU4zVIIx7ZKbwZz
	1WiNLHyPb0w15fZ137uS8TY67wtS.7hw7Nuew4Rsbq.Xl03bixsUkkps6VvyuK5n1Tw08vnpPnDM
	jisdI4rMmOo2E7_lK4ty3RK18S2UOHdrupyGZ4t3j_cfcRhrDB_9_guOga0INrAjTR3oT2T7kVCT
	BE7ghUKFK1SjtkDlQYt0Ldakv4MqBFAYMjybEYq39elGeMG6DkPuPxlXtTE._wc4hX.Hcv6D2Gln
	.i0mTaR13h.px.VwkOJsUwxX_FwViOdkAt78lkOvrg_cePo15ItTKD5El5c6RPdfvxcEa5ujRLBx
	65F2XBlWaauIEZ4SWGANnEUw1z.ohBR0H7IU.t0qNlEx5724H7f.sEIi663.n5NTe8PTVzjSBUp4
	OfaAn5RV_kIu1En7bMM7E8qCSfIQDAZUPYy6TjaRwdHpGrY3F6qPmW5x8SgWsxHMGocAkOMW3Rqs
	eWELMTsf7ulgUQ6kqBJk2iE_xujkNN9XwAkCYoqiI3sDmdd09spdZvjRCoW2acSPRkNGBqWvQ3x9
	0l1O9vJz_.wEQ93zivMJJ5ym5JBKoMxv0hHrqXv6If_9u3qus8s8R631wWAW9vf.unvecoTsAb2x
	kCUR.rKnpBh0.GH45CvSpoaBE_3Kkd7j3KNkNWoBt1TUPLD8k8bnKpT_H92RnFY1MF.VVyObJs5H
	PMHPIFFmIdoPQ4XDT3y3hYCISQkbyni0ymt6HopoMyqYKSSdxiYRW5yYOL__NyHWZWobIEU8pgX2
	.aEMjeC6N2vBXfljGnDDMaKbAekC3JBSjg9LsSYErlqRfPdVuSfOVW2M.Qkx0KG4O.pwiR3p_QYO
	kUAFd2FjjyeLkD_.SZJuWlMcUXcRLkAajc.6RSQ88pIpN4agcQhikknM.hczccHa3_u4KYpOcxTg
	ITrnu77c1YpXzyXLjs0pw4NCzNoLpEEHOeUEUu20-
Received: from sonic.gate.mail.ne1.yahoo.com by
	sonic304.consmr.mail.ir2.yahoo.com with HTTP;
	Wed, 28 Nov 2018 15:31:12 +0000
Received: from roi77-2-88-168-223-194.fbx.proxad.net (EHLO [192.168.1.3])
	([88.168.223.194])
	by smtp420.mail.ir2.yahoo.com (Oath Hermes SMTP Server) with ESMTPA ID
	aa4892e171b242cc4346fd37055fda4f for <grub-devel@gnu.org>;
	Wed, 28 Nov 2018 15:31:08 +0000 (UTC)
To: grub-devel@gnu.org
From: Sebastien <sebmansfeld@yahoo.fr>
Subject: Grub2 Reiser4 support
Message-ID: <1422d1dd-5794-897e-6458-0f3f2a26d4ee@yahoo.fr>
Date: Wed, 28 Nov 2018 16:31:07 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.3.1
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="------------289AFD72DDD5599403E1A4EA"
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 77.238.179.147
X-Mailman-Approved-At: Wed, 28 Nov 2018 10:53:56 -0500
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
X-List-Received-Date: Wed, 28 Nov 2018 15:31:24 -0000

This is a multi-part message in MIME format.
--------------289AFD72DDD5599403E1A4EA
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi,

    I couldn't find information easy to understand regarding Grub2
Reiser4 support, hence my questions :

Does Grub2 support booting off a Reiser4 partition ?

If yes, starting which grub2 version ?

If yes, what must be done to boot off a Reiser4 partition ?

Thank you for your help.

Regard,

-- 

Sébastien MANSFELD.

1 Jean
<http://www.kingjamesfrancaise.net/index.html?v=kjftext/JOHN1.html>
4:16-19 (King James Francisée <http://www.kingjamesfrancaise.net/>)

--------------289AFD72DDD5599403E1A4EA
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: 8bit

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <p>Hi,</p>
    <p>    I couldn't find information easy to understand regarding
      Grub2 Reiser4 support, hence my questions :</p>
    <p>Does Grub2 support booting off a Reiser4 partition ?</p>
    <p>If yes, starting which grub2 version ?</p>
    <p>If yes, what must be done to boot off a Reiser4 partition ?</p>
    <p>Thank you for your help.</p>
    <p>Regard,<br>
    </p>
    <div class="moz-signature">-- <br>
      <meta charset="utf-8">
      <br>
      Sébastien MANSFELD.
      <br>
      <br>
      <a
        href="http://www.kingjamesfrancaise.net/index.html?v=kjftext/JOHN1.html">1
        Jean</a> 4:16-19 (<a href="http://www.kingjamesfrancaise.net/">King
        James Francisée</a>)<font color="blue"><br>
      </font>
    </div>
  </body>
</html>

--------------289AFD72DDD5599403E1A4EA--

