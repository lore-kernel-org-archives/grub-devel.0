Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C83606A33A
	for <grub-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=qLlRqTx8;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmx.ch header.i=andreasc.doering@gmx.ch header.a=rsa-sha256 header.s=s31663417 header.b=rMjWy9cm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=lists1p-gnu-org; h=From:To:Subject:MIME-Version:Date:in-reply-to:references
	; bh=bxX0SiyKVvQl3iNwQXdfcNjE7/7x75cYfVfO2ZcA0ew=; b=qLlRqTx8B2+H57vzYOsbPmpW
	OgyBm0ZfUSQvv/TadZ2aPDOI9Lg80q7mHiu2spIp4FaAwEECijtmSasm6GUBNzmiuUtk+1QcOfbFU
	xOq5CAxTjX8RsqZ/D+XtCvxDbB1cCa5XvCEXg3VKS4bqYHWKkmjoaMWoDbaRz7nMtGSZhH/Y9gSmy
	JbMwoxZE3klXujLZSTV3AqKJRZlkXFPFAbpNAOp5S7QC0OUfvLu/12KbPCXmJcL1EpqptyvRaabSU
	BcFoRcs5kqvznYH/7/t18EIyoctILoDK/XzIaoNVw1fWrvuiefLoq5EGEyOHAQPVsw8jdPdpQ4OX7
	+tMvI1Mz0g==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xY2hN-0003M6-Qz; Mon, 30 Nov 2026 09:49:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <AndreasC.Doering@gmx.ch>)
 id 1xY2Df-0003ld-TK
 for grub-devel@gnu.org; Mon, 30 Nov 2026 09:19:04 -0500
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <AndreasC.Doering@gmx.ch>)
 id 1xY2DZ-0007b2-5C
 for grub-devel@gnu.org; Mon, 30 Nov 2026 09:18:59 -0500
DKIM2-Signature: i=1; m=1; t=1796048335;
 mf=PEFuZHJlYXNDLkRvZXJpbmdAZ214LmNoPg==;
 rt=PGdydWItZGV2ZWxAZ251Lm9yZz4=; d=gmx.ch;
 s=s31663417:rsa-sha256:UOcT/wn+xmpVUu9lF0bjghCgPpsZ
 BIdaKg934pZXUsvKQH2U9I4P0baZngGKghwQtdsFyBQ4qx/iT/dspf3NaAbDwMfmucTaQbjOe0b
 RagdUVxwbJj0To5fq5KYU9KdwTnPITNzWdCnrEk7UUcmyQUS11km2QAHLyAOKWrUZiL0irPxEPK
 LwcCcC+M8Y6nCSMzOm4TWvLfDaL7ZWEMdYwiCMEW1YwoL5vFuxhOTr21NO8UsCfBAYgcRq70kEd
 E3URhGk+9s6AeLms8q3kielzG1cRgfQBHtb9NrCbx7Wh6xQL55jmo5gRRv44TChkmmBUIaEga0S
 RKZlzpj44EUZwQ==;
Message-Instance: m=1; h=sha256: Fl9WaK5GBshoqH36LDuimBFVh80SXEJRjldt9Ad74ik=:
 edKwRwFjpITMzLMWvZbMHPAK/3DAuSscNvdm3gWdLjY=, sha512:
 x4HyKaIfC3rQqYFNhWA8pLUV8thiuTabJNaAKybe6xJwJIQdQbMP1pXVz7lz3FW0oUvP0EFlTGMw8SMhcJVOyw==:
 MqM32hh6ML46MIRyLULjP4QeCWj+NH6gPVcC5+zuBgo04ENbGLsxuZbVIvbN8cHzOJd4hwwpCL6das2gtb6Shg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.ch;
 s=s31663417; t=1796048335; x=1796653135; i=andreasc.doering@gmx.ch;
 bh=EwKGoT7NUVrNPgb2MGAelJEw3UBCVdzx/AdFl2z+mZY=;
 h=X-UI-Sender-Class:Content-Type:Message-ID:Date:MIME-Version:From:
 Subject:To:cc:content-transfer-encoding:content-type:date:from:
 message-id:mime-version:reply-to:subject:to;
 b=rMjWy9cmjYF4oFq/4dXuIyhX024UqFd9wap6jPYh/IAP1JcBQXJ2Y3JuXUNN6buk
 O8+3ACMyLyB82MjalK4WrHhVZKcGymaQDfR71l0JBcqj2wt8SFeoN23jx/J8Uy4gw
 Dgw+ZUpo6szHIkqM4w/u+d1fioqgnPOEFoJjExyXWj9wcWTlFdfUZj9qYw3DYrPz9
 qZSJNEBM38ChhwUNa/k3glmq6mtBkX5+QzOOvbx7LqLGJzO2MWT8LplTXzXOB/43V
 iRt3kG3gbvq/138JJAIa2xgrKPUKrs64qJMkqlRgyJugQLVQ8AIASOctqHMSw603d
 47DDZ40GrScY8i3MeA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MYNJg-1y3VNd0yV0-00JDdq for
 <grub-devel@gnu.org>; Mon, 30 Nov 2026 15:18:55 +0100
Message-ID: <5cc61e85-33dc-482f-8fa6-f9f69a71ba4e@gmx.ch>
Date: Mon, 30 Nov 2026 15:18:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Building new plugin
To: grub-devel@gnu.org
X-Provags-ID: V03:K1:OGJ1G1ORJ+O4Q9xOKkI94ji2U8qDnEttwV3YiI1naj4R26IqyiK
 LKLB/7SEXjOHX8SLhDUB51/317uq+O74yq1UUNTyxf0otgIHGn844CPuEHkZRSuijAX26xj
 4lTGPzLbwaWMvFTKfDwrlbWcdbqLhiU6neyIJuhoR4sCFBiMKLdPQbq0Us88za6Y13XS7Kt
 tCRp3IvYAd04J6UDxG7lA==
UI-OutboundReport: notjunk:1;M01:P0:039GKby6Pf0=;Nz5dJaXl1Z2xbGYFdUb6TfhkpiY
 xkyLScv5K05EprVMxNET+HtbIDPT2vndnFju+oxoxeqy6PNiOvu/Ma1Rt2HkS66sJjEMEcjk3
 DCQU/2WYS+PK3M2DZ8v+0KxmEy/xS29VrtHQAu1l0b0hIMmX1FtqAJJybvd7lQHoADOSt6sPi
 VWwxxU1KHhuRss6ojNarLfVOEGIVJdaNSdQnH74Q6ooJYKM6Q3sK6fsxvUz6eKwYd3zSd3OGz
 NZBnHCk57WGGIAzieHLeEU13oNA/8F2SzIDUTgJ2vF4PQvHAAD6eoP+ZdbeEZ1+KKsmuVIg0l
 wuDcN6iakXO+OT3uK1mNYk6HCcTBkAtrb1FdcIl9cwvStCWMYZDzl0FybrPJbIBhARZMwofwx
 3J1j6c6Om2jMUZRBKxEkNtz23qIjr7whTW95m0f3rCJqqw3b2Xbscao1KME2GIbpGXLUA+1Mx
 xT7tpGCrWSKufteY5YuGM9eGzjnnhsCT+q5TKUUhZrFdZdgVQJ83m3jORND7aH51DKftwA0qY
 WJxwWU1jp863wlrDyMIW/jOhdQMwIESsRo2dcD17fp2bnCCBxC6Kgf1Fj/z5VwZjK5lZHd90k
 gyOMDmOxbQc2SgvgV3BundGRTUpxTw0EWAFaX0C4HU33LbBx7oxnowuI2hJZDgkJwH6QNerC7
 dHnG18qx8GNOpfXOhBm0pYuiKlbEvQMvspjl04BdS8MDegQhLAnD5pMHqefJ3LWf7U7+eKxdV
 HEZqVtA3ZbEBZYfsVg7u6N5Bker0S/L6uUos+cGyZ6zdifE2dOfmDfbpOnIcuHeOSimRblc/B
 vlAfSz3bPGYMjA9kxL4BZh6nOnNWe/tVskBsb5VsKps0Bi03zf2EJUP9cJ2fNqtIpfRTOAkLb
 RLt0KP5uXSvHXLkjfF0pkhXgWAol+HklUtd4PC5IjefEeqyU7ckkQYsNnJbXpMdopSSPIoQe8
 LPPghkCIGEobO9yEe2BgHk7cFnV8ukbtpeQ+JZE27dhioh7O2XnKY83BsACpH/Mgzocvpr+1k
 pNtIxRkz2XDAdobKze6n7x76nMgU0KH4iufDItaMw7ItD/D8W15aDdqInl/drSIE1kjavSIVh
 7D+jS0sLOHZcjxBD7Q//DjChRgvx1MMyN48RaSHrxhVgSqFwWMr3O6k9oGhPYwnDWG0P9iwZz
 6jbmeN/iueAaBpzRBA14rDr2VS1h8yD3xrpJxAIk98wkz3GCw8uXRj9NKRIi1d/t44YbkjNKb
 nLfNUmh25+hIE1wrsjvy9UuzQsXBkJnF6dblSxRveasQ8/lxvHubGkQ4D6sXXHHiR96L6Y8W8
 w9kc4xUihvVCGzH6eRvCi/mA16UZAm2wwMT0uK1PxO/Z+SUCIli2tB/g3a8dSzK071zRqCf2r
 j98nGCgTFhIRXPCYKxkDnJ7k4C6m7pUVcM3fwNrBm0MSJifg2RPbGUWXZ4EHdNYF52jDkLi2a
 S4gxJCVg+vXkzwSJlHgPKxJey/tBWGHjNK837gYXr3bO+J65qYhiIVXT7REJDATpkNKFLh3hk
 CnTPLNrvLUmez2gjfoW8l9Ess2w+bWzOFwMCLo3kcNm1JhDlHEW9nFJctvYOeAnaPp8YWXRoY
 qi0BjPTUX7F/TtXOYlyopwj90pA8sCS5qnTS0MwW9zeR/I5tSrxBSjvwGoRNZOEETaK/QzXxw
 1AZICN5IcgyAMLYD+F70+ojzGz/SzkbYGAkuQbaXX+6+DpsHsKGnzKMEhD8X7XpAiyfmR3cvS
 MK86t63TGfIKpZ6papIid4cDfepq5M7s2msYStAHQASCR3gRolUMOYBHkRPApDYRKzm49ieX0
 qg4hrD62FXx+d2ivBjndj8ExCqCLGtY25F9OpvpVAdptNSGcPSGOxPKmPPDmIr9vdK03cO8LU
 bitVC0XV8WOqDNfQmFN06vyxwPv/05gUlxERDJNiyoRzuVfqCdz7yD5D5iHneeRLzkfQM3lwp
 wm+ZZBj2zzTg/gZimgZrY+WX/Sh0vblLV0F5DGGeC/2gXCK4P6p8F5l7TDDexRdCVbetINuKb
 kq1E2wP8w6SC2bZh1jPJZL1L+r9W8vxlxA7BKZtlxQxR3O0XQq+qA/N06B+pkQZVyC4YuFf4u
 h/gvabjqe0YgTqxdgGLYLw4bmx//hGKiQny0k91nOqNEdud7LfT40nOSEFG7JzjuDqS0KbdEB
 NL9nQvSR7XsjA4LaN8mFg5gjbVYRhSbaoshxu1d6r/uKO4IgzAsPv52lLY/Is+VgN/RYNxL/0
 GNIDPxVisWUmebAuVNb7qOZrMIkjAEXudhyq0FjZVIDrMgJuIwtR4BLdASKgbQv3X3YOk32pq
 dZLA+Q5fIF/t3Zj9DTgZxZYmJPDLABeR17YTsG7XOcheNalPFO1nU1CRTVDmMkBqf/wP85C7H
 7RnE2GlykqYVH7P06pSQbT/ny4RLQHtpV6rkwBvZXqEahMReaB8X9J5R3RVIQH7TSIVKAp9SZ
 KApPd+0AW17x0zM0lkgWWyUPB8/fyRCzLYcGXQKR2QuZBrxz7tKfnFQYI70FGvFvvqPlgebUY
 CfTZ2EgeR/T/HhM3sEh6DdCBGB7XjpQugoNDWfvWRUtT5yBnD2RdLLalLTDXggQaTaFh9cNKx
 AUFGsuuynp/+mSf9wfz5XLGCPdovMcOboLpylLZnpBvD5idUBWSaPMgvLBO6ADy7cJSqUELDN
 nP2txoVCIxcqctHidL/+40ufGdawh5ss9H7lU/7DSOqYerroBpBxjKUgqDb/QsznCc5wmkrYL
 4HDo9BRp+0DwiyBJ7ioNhl3VnC6kbXDk/7vpAr+9TeBMki90rsybKc+QPKDoz3XzeG30l9Uii
 9dhxXqmSmOd33qSN/YZxMYDrsKgmyAoGJ4tnjHDv2/Gyb+jtwVMA7fd2bUMymt78/FGPK6VxT
 IDEsx0VewGxTosMoNLrnTADZ2RXzc6fESLovZ2IGdutP1HGuf3NeISWLGUsO4mHwwFrtS7MWq
 7tcsduQUVKwGSBu7s+J/uV6JJgrio+4gz81HTzqLuwCBmAqq+6Y1BvP79eTyAhix1wP8QXChe
 nER92mng27FRhy1OklCcNzSo/4SPDrh/6ULdxATHEuP1P+F7kYqztxNLzKrwvmnFWh9Lrkzgl
 EunWEwu6qMBrlGrLO3WiRdNYssp3qPVdkuvM9JMfe0KM6rZ9wNsz9ECdAXrepUfK/MJf4kzcV
 HuFGQX09Q5Q0Q8+Q1eke4i3zavf50NtLFgqD6upeP5ibWHA3oiWuj1Xu0gtzm+5VjB9oF7wHk
 Wt4XmQRLVrjmtbguVwscdoh8b4xMpXWt/gkKOd5swsyJv2u89B/wkHOwEI9mZ6UejGZZkdzXA
 brhr4L/NaxiLVXuPCCa1/IhiYdL5dVIGnxjCBpRxgF9nogLmMW3nH7OJSUv8nGZpsrEOfrnk/
 xW5RFLWhysUMbTiVqf3dWD2ETvRZKT/Wxg8wdc8t0GYr4I4uwEy7NDb7t7b53N4KYuBngS2gE
 I7nHjGwqrbRJ0NizTUCczQ2bzVAjFvP1rxB0GFoqdt2FmFSgaq0RIB0GjeMVvwTfPSfUwN8ID
 Dqkxh/4YvyAS5s1QyTrnDRgXW9pofl49Tz1rDwLFcxLSE5F5hOLNYFrFNeQgq9gBby33rp+XF
 P/D/srgliAShW7KNuphLfcz/2QS6mxVpZ4JODSUiloUZ0GxM03M2Jv6oBPLAbxZnykf+Z3T5m
 ong32lyhmbxiZtTgA3kfRUIh43HcmvXdFN1BTeTsqD8ak4zyLKCYiEu0HzF4dy+chzkVUl3cN
 D3+djBmnVe+WC9Z1l19nG1ao+1zK0bfklAiahjPJzGdnzxvh//7swSkE/2GvsjGQfqeXB8eUX
 JumH7Us0kgt/4Y9p5VvH+guFlen1djSG7g5pkkD+t3HwLR2i6HyIRCvTiHdUqfWYCyUKJOxUB
 RsDXSBcx8lIWTpLBXznMaOIEWB9JuvcLoyT9tI9MJ62kmEaCwrSLhrVauFeZUzmRJIo0FJTJv
 opJ1Ntz0K7/LRoPpB3Cx0tb9Hz8jYkcMZ99uWSf+tEjBmWq8qPWL0y8BIUyFkzXtyk5l0cFT1
 8RaDz7Y7N35HDqADStqWYHkf27yLxz0Ri3dFw0DoyW+dQWdKywbLkeIw6h9keKkw2mljTqm1B
 8BzDMftDCjJ9ArzaCaE9fyRfWOgn7qbCamgxBEdQn1auk1GXx78BTv2z6TplJiQhOVDTz+TTz
 2S5gpatmHj+8kvZjIVqyL63psroLLFsqWI15/SQO18d8/Gzp4l95eqokR7oowOcwQ8m3/iidG
 1EW6LV9N2x4XAz1eOiFgXVi3p4R/66fG68vBJy61mqfQcCLnBkolNo+E2n8sD736AzKfo7TVZ
 SSa8Y8OPgHyf35DagQ7CwHthHtlelyk44iQbIvxjmMbA7VvsKq76mj8C4QcX6BkEXbMz2pTl+
 p+u08uiHYWP5hpFv3HI/XS2aFREQ9VidESyJtIlpRUWtAbQoIaMUcAEZ2buvACtAzMeOf58tL
 0GSwDu6S0gmkmKE7bO7Q5r1p9oqvgY0QYke6lUoM11AOELp3Y4Vuh24gCPhEqSWBEw20Fn1aX
 pDKt+Rhxwx/wUzJvO71ZvfW5Th6hUVcM6ZgBCjKT6udt6iYs81yvBJqE2Y/PIxjow9OSnFA1P
 gRA+kKYhdSENEZPyhbxzW8h+dzoNvorak/pY82bJzHckUpgodg1XKJYw9O9J01/+X0iNs6USX
 deIMLyYKZrit9oYWuvf/G2/8K+nRfJgbSgKpeZj03Wtk4AuMTdh09pteBIzlKrrcPgHj3Xheh
 AkyqMMSuiuXa/MKz3dh1oceZ4EP7Hgr+4iShsUIbOMUtkmg9FAO/nrD2eeEkdNQjDs8+qdyjW
 sVUaqs6htfYRnCMWet66MwHYiyGkbAWZQ7JuZhQT9f8XYnQ+WOvq233UPt2wH2t/oW+NUcjSY
 eAAqsGLmvz8+jJ4eYBDiQHFHF7LiwOzJQDsk5/d8Qjaq/2CrvxZ8h3SAhYg4gpiB5nTeZaLo7
 6TSBRVegmglicZAPrBDS91wWL4g6eYj2l06F1QVBC3BsAeUfCzkUG1Lw+wxrQYc3BMQ3jSxKA
 hkW5s9FEl18Tzzr4YqyuFakbm/ma528HB52MbUaUbnyIWTBFI/UtxdR4YAsitT2gxpTogzCZU
 N6zgNKyRskuDYEu2qoZEyTmc3UxUztueznpjvFEZ9g/8TKAZ/0brcgRAnGCE1o+Hiukc6bPRt
 aaI95tVnbEHafbjKP9PdltWpYyrgNZOgWu5gXhWFggl+y4utkAnIozS/B3PV9qkY++ZDkaalP
 /p31oSHanUe+u5E1wAdyCgmRBIAm89JrajJyaIFbGaIOOaZV7dugLZSfqYLLBVc2h6cPx02cZ
 iFCt4W1Op1lLbg5jVyrIVeVzNqDt0dATygf76o3s64jQ2hepXRyESNnOuv+/7W8i1eFwfisQG
 ZSpUuTsDYOaMS+fercYmOpD1FCHHwWMzlpdQ2P19Ve0RqJBkxjQZhtEp02QUCsuzAxhva1JXO
 tGh+dgX2k+yTcVjCbHcaR5gLaVHtIdJEvByGgfXbtXJ/+3UxbeLAls3yVvAjWF36ve0ln5Tig
 wpse7whQKVjgqP8asoLCYPTUnIz44c3LGZ5r4hfk9cRpb7YhXs8IUK1/uD+HPeytWyWldF0mX
 wmH9DufU6w9CoeSFDd2NNBYLRskth8w3kSfWkI+2YuodTEAA9cAZ6f1+rFkQMQnViLQk2Saip
 Y8K7eowf5GqM2GON3F1Oo/spWuuLVkFeg4QztW10B70cEI+EDBe6WryJYglTJOQ7YmEjhAGl8
 ZOfZPjkcbahioOU6sbR/sctEgFqeakBJ8jt4+Gxx9z5GqXWZ4xwrKZXjkrJ0PC9qYAvI3i/cV
 eXq08dqLsexQnVzq+GqPxxKN3c+onaKjD8j/Kl75lNNpnZ7FL7Szt5Ff8N2VNhwrx0Z4+6uGu
 oJEUjDfuKyp89FEQXeOGXkrY3MYkg/mT+e6mF6gRMrpAS+i6P6VFZT1Ao6zqO5ZJPoOSW0SBc
 sZBIfTd6DG2rNU3lkxXGU/ixOjdhqN+CebQK9AyJBqTbCclg0P1paL3sn/zPF1xbr9tjk9CDl
 iAHply3444PPKS9AZMBRORh/L3ViDTCZja3adTO9XG5QbwbqX33ZwUGU3APmyjZJsyQw9O5uK
 ssZblxAgBKYYUHVu6oDegVnptOFO3rrMC7LCBkhfBDLBjGJzbyOhJ3tNUKP044q42ArrhPWHX
 rF+Ot+t9ES+txg8XNvmkaXaAupOLrTcZPUNUsEGA9brVbZGuxniU4wTV1njeUQtvI5tUtFT+C
 /B3iYxBIU8/QEa1kzpDkgqUEkLEWW+tVkywyeJd838YQUGJaS8nrDNaoygFzXnUmybouAg8SU
 Byz66d7ub4MmlaDTHVmE9HC27sabm5ccZ5o8lEG28FmcrvqKGFBypePNQGouC/V9m8ylyvCTa
 7xkgtAi3E/xlQ2nHzcMqyXRQNS9C/8OmqVLstdK93KeTEcfiAtxoYYyG72ulAgo2YXTSlazow
 XaBSELOlR6/5DP+ORjhsdOTj+ASAJvjnl7exHntjBEX1rLggo6zoBNSdXrOdauSyTLTzAlYfc
 ReuL8dhetjBSK5sUFbjmUAoUaaXxq/9YYcZ486h4/51j9B5NXmNeZ78uLLo4PWev88omt+V5L
 TZfNLjnqZYPxQ3cTTzZgyfb725HndwIqLuqnismSvae3UhitNsF0Doi6g3roR6r03JwpYSCU0
 MTidvro/IHTODJlLgJxJbE+c33W9z0T0vM55oOUz4ZqCI5I4EfliExnJQDMhx1bLZkVtob7Aj
 CBQOvG9NCFdLUGUS2JdaXzHtWB7Os5pT66ZSgcGZdQQig/IMMKmfg+OZjfKy+S9jsxhANBDMV
 65vBtwbwA6QT8tbJ7UOpIbLvMoRxsrjiSSBTAYtN+KrYCxzeBVtAcRycLk/04vXkQLjPSoFqo
 ADSTy25BQ0xSQo3MLNdcf1ZPXm9luMn64t8fniqcy+nEwP862Ug1NubpZkvZrT/A0B6PEAm49
 zLvfKAK2AtFY0UhfAbiIkAS5QW+FcRg75ZbDH4HGIzKjEl5GInvDxeEytUcUA8sV6FAxD7UlF
 HjlwFQ9RZszQ0odugBOM9u0xGb6IX/l/Rl9Kqv5hNtZE9u5VGYjN6xLcUkE6xmXX1ZZ5V98qz
 cn3VUgZKe717WQ9x/hUDgmEgn3PfESt3f8VlC902Er78fT9dRfMKvJeU71WyrnwrB4IWjDoUm
 1vKK0OrCptWwtQ0ooDj4zOFZ5lrWH/s+U
Received-SPF: pass client-ip=212.227.15.18;
 envelope-from=AndreasC.Doering@gmx.ch; helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 30 Nov 2026 09:49:39 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Andreas Doering via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Andreas Doering <AndreasC.Doering@gmx.ch>
Content-Type: multipart/mixed; boundary="===============8432547805774317167=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--===============8432547805774317167==
Content-Type: multipart/alternative;
 boundary="------------C4b8wNn6BVWhj9JwdUHHqrSW"

This is a multi-part message in MIME format.
--------------C4b8wNn6BVWhj9JwdUHHqrSW
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hello,

I just subscribed to this list because I wrote a new plugin and my=20
building process is somewhat messy.

I work on debian and started from the debian trixie source repository.

My plugin consists of a single C file and works well with a VM.

The purpose of the plugin is to reduce TPM PCR clutter when simple=20
parameters are used for booting.

The need for this came up during a recent project, where a counter=20
(maintained as grubenv variable) was used to retry booting up to=C2=A0 n t=
imes.

Since the variable value is expanded before the command line, for each=20
try a different string is=C2=A0 registered into the TPM.

Hence, for each boot option and trial a different overall hash results.


The concept of the maskverify plugin is to add a new command

maskverify

with one parameter, a regular expression.

This pattern is applied to the next line and the matching part is=20
replaced by space characters before registering into the TPM.

Technically, a new verifier is defined. Upon first use, it searches the=20
verifier list, and if it finds the TPM verifier,

it removes the TPM verifier, and registers itself.

Whenever a verification function is called, either the original verifier=
=20
is invoked, or, if there is a stored pattern,

the pattern is masked and the masked string is handed to the original=20
verifier.

Upon termination, the original verifier is restored.

Note that the mask command is of course included in the measurements.

So there is no security gap because an added maskverify command=20
elsewhere will be recorded and change the signature.


I tried to place my source code into a subdirectory of grub-core and=20
include it in

|grub-core/Makefile.core.def|

|as described in|

https://giddi.net/posts/writing-custom-grub2-modules/

but that did not work somehow.

I ended up using a separate subdirectory, extracting all the options and=
=20
pathes from a compile run and collecting this into

a script.

I created a second script for the mkimage so that my module and the tpm=20
module is included.

Therefore my question, how should I create a github repositorty to=20
publish this project, in particular what is to be included for building.

I will add some scripts/instructions for testing, but probably not a=20
file for /etc/grub.

Thanks for you help.

Andreas

www.topas-research.ch

--------------C4b8wNn6BVWhj9JwdUHHqrSW
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv=3D"content-type" content=3D"text/html; charset=3DUTF-=
8">
  </head>
  <body>
    <p>Hello,=C2=A0</p>
    <p>I just subscribed to this list because I wrote a new plugin and
      my building process is somewhat messy.</p>
    <p>I work on debian and started from the debian trixie source
      repository.=C2=A0</p>
    <p>My plugin consists of a single C file and works well with a VM.=C2=
=A0</p>
    <p>The purpose of the plugin is to reduce TPM PCR clutter when
      simple parameters are used for booting.=C2=A0</p>
    <p>The need for this came up during a recent project, where a
      counter (maintained as grubenv variable) was used to retry booting
      up to=C2=A0 n times.=C2=A0</p>
    <p>Since the variable value is expanded before the command line, for
      each try a different string is=C2=A0 registered into the TPM.</p>
    <p>Hence, for each boot option and trial a different overall hash
      results.=C2=A0</p>
    <p><br>
    </p>
    <p>The concept of the maskverify plugin is to add a new command</p>
    <p>maskverify</p>
    <p>with one parameter, a regular expression.=C2=A0</p>
    <p>This pattern is applied to the next line and the matching part is
      replaced by space characters before registering into the TPM.</p>
    <p>Technically, a new verifier is defined. Upon first use, it
      searches the verifier list, and if it finds the TPM verifier,</p>
    <p>it removes the TPM verifier, and registers itself.=C2=A0</p>
    <p>Whenever a verification function is called, either the original
      verifier is invoked, or, if there is a stored pattern,=C2=A0</p>
    <p>the pattern is masked and the masked string is handed to the
      original verifier.=C2=A0</p>
    <p>Upon termination, the original verifier is restored.=C2=A0</p>
    <p>Note that the mask command is of course included in the
      measurements.</p>
    <p>So there is no security gap because an added maskverify command
      elsewhere will be recorded and change the signature.</p>
    <p><br>
    </p>
    <p>I tried to place my source code into a subdirectory of grub-core
      and include it in=C2=A0</p>
    <p><code>grub-core/Makefile.core.def</code></p>
    <p><code>as described in</code></p>
    <p><a class=3D"moz-txt-link-freetext" href=3D"https://giddi.net/posts/=
writing-custom-grub2-modules/">https://giddi.net/posts/writing-custom-grub=
2-modules/</a></p>
    <p>but that did not work somehow.=C2=A0</p>
    <p>I ended up using a separate subdirectory, extracting all the
      options and pathes from a compile run and collecting this into=C2=A0=
</p>
    <p>a script.</p>
    <p>I created a second script for the mkimage so that my module and
      the tpm module is included.=C2=A0</p>
    <p>Therefore my question, how should I create a github repositorty
      to publish this project, in particular what is to be included for
      building.</p>
    <p>I will add some scripts/instructions for testing, but probably
      not a file for /etc/grub.</p>
    <p>Thanks for you help.</p>
    <p>Andreas</p>
    <p><a class=3D"moz-txt-link-abbreviated" href=3D"http://www.topas-rese=
arch.ch">www.topas-research.ch</a></p>
  </body>
</html>

--------------C4b8wNn6BVWhj9JwdUHHqrSW--


--===============8432547805774317167==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8432547805774317167==--

