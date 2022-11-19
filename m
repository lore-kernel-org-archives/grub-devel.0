Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1owMwG-0004ad-Hj
	for mharc-grub-devel@gnu.org; Sat, 19 Nov 2022 07:27:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1owMwE-0004Vu-EK
 for grub-devel@gnu.org; Sat, 19 Nov 2022 07:27:14 -0500
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1owMwC-0006NH-Kh
 for grub-devel@gnu.org; Sat, 19 Nov 2022 07:27:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net; s=s31663417;
 t=1668860805; bh=lZoCwnxa5JJqVwdQpqbA4xf79OiKTS+vXux2lFQ6mGY=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Cc:References:In-Reply-To;
 b=oz14glc+glRc7CCRxSUy3+gGJLkWd6XPVj/fZF8ZH0kAlYKPgsOKL5aKS9+t5SVV9
 OeZ/6Dlt4AMWx+p0GsOFnL5MB2DIatS7zOzVNInt5UEIk5AXLPd+Tkmu9vye0xoxOt
 vZ/omHX4NlDe5ocL+NePP2uM4ECiWOR1Zzdyr+wETroNiFghK6xEYoX1vVija+kfkk
 bCvROkEbkSbaD/Swd9sS2HPuLoQuwtGErahXY3RjezPvKK00ZQ3hKBIAvUuaf9Xi8e
 IdyqCIFuTwgTINLLHIC3ug1EKCMuFeNS0M9Ht/vZZOP+KBrK+iShX+0KQ/313XzdnB
 3DCTqBukcTQvQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.236.73]) by mail.gmx.net
 (mrgmx004 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1Md6Qr-1pWFa33Ch1-00aHV7; Sat, 19 Nov 2022 13:26:44 +0100
Date: Sat, 19 Nov 2022 13:26:17 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: [PATCH 7/9] fs/iso9660: Fix memory leak in
 grub_iso9660_susp_iterate
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Cc: fengtao40@huawei.com, daniel.kiper@oracle.com, yanan@huawei.com,
 zhaowei23@huawei.com
References: <20221119103946.657744-8-fengtao40@huawei.com>
In-Reply-To: <20221119103946.657744-8-fengtao40@huawei.com>
Message-Id: <30939400416853226782@scdbackup.webframe.org>
X-Provags-ID: V03:K1:TNHveN0OwY9DltOqHkYzsfRXYERLPckdtNGvIr4cZC7MoTChiFe
 A23TIlKWmfdzuZ1p80E7FljmGU1wEmC8sFTAkXGWF1Sut56pSBU+nuRUYiwGwkCndqxcRkr
 ebcv4fla5uPg64QrI6U+xc9qX2xAwdx7o7G9RBpXLTMUheyavoW0RmIJ32pjGHtJgQBkAWt
 nDg8f2d1XilIxvnOH5LYw==
UI-OutboundReport: notjunk:1;M01:P0:mHLfR3dgmWc=;IqqUAKNNngsLHDY9c9Xp2/JFk+9
 5shEbq8dHNzpGwyLXDFGJKsRCD9hZVOre7ZsCO39/TQDbz2v7B0zvDQl7uCx34QXAIa8YXWFZ
 q2ZddXrB81nEhABSv8yh/SBjT5mctJYFJCNoOlwvWBmdcptyuTpNywOp+D4eiifLYTchJ8tU7
 vT9N/PnmqLPBL/qzGNw+tRccq7iUU5IDqPdCb49y3hSphachBJ5F2f7gZ0ZPDdvRk9iQtGiPL
 WZjyQ/ISHCKn82A4jQe05IhBllQSSpIqINrBEmbP/hzH7VeLvcUKeK+ArBeVYSDKLEZukhIE7
 q0sNEMRYp3CdIEU9+CYyaaz2udhsxhNVO0+EF/SnZMHuM+JAhlK0zxqF6grkYS98vSEQ3C4fT
 hwF+yyDURSm+DM1pWdHp6qNSC0a3eDA6FqWzO4pgIPv166IKO4Ap1MrhSLnRvICmw+nBS2Mhe
 9EUYpALkDr0Zzc7doUb8dVBfGn1tIlZAeW4T/VSIzJWbO50ScBiKhPA14KqKXN5wYnlNfrbps
 FEmOX0ASFAT/UgJdcZouOD10Mu83tpeAmT+ytX2w0/klN9OhZ76765oeiXGINRSz7bOM8r47L
 goH+P5Xm5vWXZefNOSUiBw6iuh9Z1i24TuhnHNbkm9DOWSYdHS7gIsnooXIaYrsdPdZLgZjlr
 CuhsajKAiUBDaUWVM1XFf9a2CyUdE06h2uVplNRblVv+AUqaPk8KhtkyVMLYZydDGvGLgQrLP
 BeHM6wHsY/NeKTd6Ro0XvZRrRjIKRG+JE00MjUaun1LHeUopdO76w2rY6nWSlIxQ6sS3wWWba
 sCUozVsfjCY91CTqF2IveO288ByoHXXodKBRhqLKwjBoHhrfXcqlGXhQSlCWwj6R1OkskkbQa
 yd2C40xDP5Fs3OEPzQXSWCoYRDa0LLpDGXtwCA/WtiNYUYmgJv8tH8LyIGNX7V78qvhfIo6Z9
 btOU8SzFGnq9xjWJQmOs7UZg2gY=
Received-SPF: pass client-ip=212.227.15.15; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 19 Nov 2022 12:27:14 -0000

Hi,

on Sat, 19 Nov 2022 18:39:44 +0800, t.feng via Grub-devel wrote:
> Fix memory leak in grub_iso9660_susp_iterate.
>
> Fixes: 99373ce47(iso9660.c: Remove nested functions.)
>
> Signed-off-by: "t.feng" <fengtao40@huawei.com>

Reviewed-by: Thomas Schmitt <scdbackup@gmx.net>


Have a nice day :)

Thomas


