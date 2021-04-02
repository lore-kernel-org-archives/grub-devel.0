Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lSLNt-0000EY-Am
	for mharc-grub-devel@gnu.org; Fri, 02 Apr 2021 11:06:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45338)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1lSLNs-0000EO-Bk
 for grub-devel@gnu.org; Fri, 02 Apr 2021 11:06:52 -0400
Received: from mout.gmx.net ([212.227.15.18]:34343)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1lSLNq-00089T-00
 for grub-devel@gnu.org; Fri, 02 Apr 2021 11:06:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1617375982;
 bh=SzeV9YgCX7SvRePYyMuFeGMPhmARX6DIREvP150boGY=;
 h=X-UI-Sender-Class:To:Cc:From:Subject:Date;
 b=digI3RdDVfmEeScK6/vyqf1+7oX9sQYVDWRLRsBLa2GlP43VED/R6RLSQSUp7Pt5X
 2+2qb65Txlp8mWS9kNcdOY8fzisknDxdQC0/dwxToRsUtmcWOdZ707GgwUQyTf1OrC
 EUBFz0qZ+4TKSGfucJ8jEWjl2fVBVrSCTycomgSU=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.35] ([62.143.247.63]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MdefD-1m1P950Yzp-00Zdle; Fri, 02
 Apr 2021 17:06:22 +0200
To: Atish Patra <atish.patra@wdc.com>, Nikita Ermakov <arei@altlinux.org>
Cc: GRUB development mailing list <grub-devel@gnu.org>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: GRUB loader support for RISC-V Linux
Message-ID: <2b4e5ee2-397e-e96e-0072-be2556827879@gmx.de>
Date: Fri, 2 Apr 2021 17:06:15 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.9.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:OD+0BHQRA5p2GJdUespN0Wj6yBJPsHIUjkspLDvVyEcxBoCblIh
 iiNcla4WxPXPRrpEBLO6L4K3pOnfBNEvqUDHVq/hDCyYxYUd9gspbYTStJUZxNTTnnoUj34
 DEVHpxYxJ3dGqcq387cU1uxV/dvm94jbxPU5HYoFHtT2aocBaKWlFdvzDRkCifm6cerEwOo
 UM5HIvE8yawy07E1t5UjA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:AzwLA1Xv/og=:Sck0IVbF8A6cwpi1otZyDq
 QrzWXW45+e9Cp9+pEp7gJ7qEMl1T3J4dklcpVugxH+8LvvTUIWnzlFasATF09xO3v/7WBCp6x
 b8tR1N04MeMjFn75/DjrhsVebs4Su2I3lyaoVf4ExwaMHSHcfnAR9w9te0wdtbMHkEg3ZPwvB
 h979TAIaxjpIZbHNa1Wz8//mJWzfHvCrK5pAzO+Syw3UWE90LXX2EKS5nUv+hzztjEDpnra88
 ilJDvpnIpSaBz6szXp+pP1+TWf+E0sHQ8M9gXFuBmmDO3ktAgXJ75IlSyC3NzzsmIJ+UwL3zb
 GfBZKYKCJvFDgCt/kXE3bx395YmtWU9dtjiUMZpNQCK7xFC+Ly4k+Lye4N9awK8tDCQAc2b8e
 v8NZIUycyR831GQURmi/AtF4gbKynH6pdYfocQlErjgZgMSRGmvjgFjk/mrTiXvu4ZH1J6WRu
 oLeNO7aN2Dc1O/FJoY0a1/nOVfIRNy4JARQQ04J3ZSDZ8KgOQwmPv3mVkJnFJrSkrnBN3q6K7
 MP+IhfUBF1vbEKE+R0w8LEpPK+jcoxHOkrAzpnHEmrNKvXcT5qDZ0R/ey/mGCD8YeL/nxzzlA
 9jkWKOi1B4OahaTff5lV0HVQVw5H7/dNqAsQbiUxI6+VJcZplMnw0S3q2HbLdefMtrz/21sCh
 EMeIxTQuEkDAc0LnNIYvhB/srxvaYlk8KtGdr5n22nLkrTYUBGr48D/pbDOGel631A9+5wQ7U
 9GrhAIF7b8RFo3cqijEXYPQ5L13awp3K2VpcynMlJxviLNiOHf49sUCI6fIe4urWnDeKk1X/p
 oMv/YDN974sCfO4Cu4UAJJGUPQ8eQ3FMNWYykeTUVaApsovJUzNLz3vKo+EKP98AAGMgJhTCP
 8C4dkWRtLRkx3NIGhhnfHft5K/m8U3EA3PXfJ//pGx+jc01IXQBOYXsC2C3vzP44qB38QW/ZP
 SeVOzXNJL8WSB13bLpG0Mnp6s/I1RwxodDDXxb1mkHm6QZHddEgl+m+f6VOYr/B9MtHUubiA0
 EjQqnlqVvKuYGrrQlV+0mXvGDXpscl8d7DDATq1puduE4A5pxSpK1iQDa8BAqD8GmoJwzWjq0
 aSl2K5V3Rptp0r7Y2RqZXqN4KxGSUUYbnpYHSvVNpZPHKK59eRb3//YIdrHzvEKJdoFT8b21S
 WUW39CAzRRw2BFfi7dEVV2vcyspsBWjkP9XfY+JSXN4qZCrtVyjTiq5zMo+qqpVbXIzkQ=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 02 Apr 2021 15:06:52 -0000

Hello Atish, hello Nikita,

I have seen these alternative patch series implementing launching Linux
via the RISC-V EFI stub.

Nikita Ermakov, 2021/03/24
[PATCH 0/2] Linux loader for riscv64
https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00343.html

Atish Patra, 2020/04/26
[PATCH RFC/RFT 0/3] Add grub loader support for RISC-V Linux
https://lists.gnu.org/archive/html/grub-devel/2020-04/msg00203.html

Do you have git repositories from where the current version of the
respective series can be downloaded?

Do you have started to consolidate your work?

Best regards

Heinrich


