Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1phzXa-00023i-Sl
	for mharc-grub-devel@gnu.org; Thu, 30 Mar 2023 17:10:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1phzXY-00023U-1M
 for grub-devel@gnu.org; Thu, 30 Mar 2023 17:10:36 -0400
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1phzXW-000624-1C
 for grub-devel@gnu.org; Thu, 30 Mar 2023 17:10:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net; s=s31663417;
 t=1680210628; i=scdbackup@gmx.net;
 bh=qDd8WBfJ3dg788WcJxA8icra72YgcnYwyqUykfuziWw=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Cc:References:In-Reply-To;
 b=kpsvwXdhnz7uBRe3mDKdbvoXW9ThfmDu7fahYgG4QA8BJfK5kNBd9IAAWxEcIXs5q
 fczydN4FrONukbMY+V/McDsZ3TikKHPt0uIkWUZZZL01Qpv4oDzmdjA2PUktST88go
 EKHd3Idqg3hO2ah/+/G7hf7jbJw1XqsCurVk+uCaCcflshWSscNnAFDmAGj8k2NkLr
 4GHVINB4bZGWhBqmoxLFPPYWksf/97Qu3jwGOBEuQ6Q6xe5d4aPpBXfOVrr2p6s+qj
 7TrE0pA+f4jQNBm0cDg07rljezi5Ch4xqnOPTfQkbRWIz3fgPgpj0OYWUYqN+yzapf
 UgVj6LeqtucTg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([79.222.40.134]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MfpOd-1qNLq91xFJ-00gG1V; Thu, 30 Mar 2023 23:10:28 +0200
Date: Thu, 30 Mar 2023 23:10:31 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] fs/iso9660: Delay CE hop until end of current SUSP
 area
Content-Type: text/plain; charset="utf-8"
Cc: lidong.chen@oracle.com,development@efficientek.com,dkiper@net-space.pl
References: <20230330183010.ndmhyzb7ebeokhzm@tomti.i.net-space.pl>
In-Reply-To: <20230330183010.ndmhyzb7ebeokhzm@tomti.i.net-space.pl>
Message-Id: <19266276877819224021@scdbackup.webframe.org>
X-Provags-ID: V03:K1:EUDf0ES9oKPAmJOdEhyR9s5AlcDxzM86hbjHrtKqtoaloQ+PbA0
 j6mfKgAKQacJ32PCkDwy+9Bn5bPdKdVVp2TkcCdUbXiYUf8Vb05YG7gTWPMlB54YEX8n/lH
 kGuKTc77ysYTJ6PLmGQ17R1HgVlcMl8YoqTKlhCiGcfOUfz2fNa+VXuFwaVUwReSyv+mKIM
 GRKRxSWSopk07PAmx8R6g==
UI-OutboundReport: notjunk:1;M01:P0:zksArrIpElc=;ox8X87cyTCrexR8qohLONrEOD5M
 SUK1ewIYOTxLOUoMIAAv59CGOBZdVLU0DJgUNyNAnyWhdTQmElW84TaZZXPo4vajg0tJv/pFQ
 dY+g7AWeFv15SYhUSASnDgHOVZEMINIwrBaPLU2dKfxyFEMFjdyQ+eQkj+XuEnR7k86DlN6QM
 sRWKhAvLn0TjVOkT+eoaI8GfgV1qAWaS8UyeDm25vapnDvCkhBUGeq3YVnK1mW2BsfjCcc0jA
 CXLX/OBmZKXYa/ZeWouMSMtgTxQT26jxzwWbBOd4yHEpbOGTE5wavBdcqfbUD2GUQZSP6mYdI
 fr97MO7zTQj3u9i8VIKLrYXrdMTEs/i8SrV+eO289oMrrPhnQ24w4G6MHBqqLFlIZnxyHH/Qr
 ZkyXZm8T+kp7oSq8wWA4ithXa6Ho1UcrrjZ3+GmZjTJB3+AS3zLrM1nF9J6EweKIurMVhTglP
 OgAgjqoImE0Yo9wLPAw75lN6jVN0edUHz6QR30lvD1wxcFo2kRDpS1Qs3b3KWcbFIqJ3L6GBx
 MODZvDAqQtRYLBMHU9LC4ztW2FiuZVvIIwyoI17BUoXz19lt+MvMignLc1wmts4Gl49lO8h3d
 IgR0G5uwyAOBx1Wj20F87RbH77eF29N6ULR0kHjX48sRsC8Pz8T5zJpR8HOf3D8vUEpXpLEIc
 564beN7FpzWsxpI7vm/MmxDbcIJPV0m5J2S9Tzvwb+Bg6pdbVnmLLv+oLWRb+qFud9x/RQM+d
 z01A0jUM/wvLew6EPWNQl8vOa3uT8T2EA6wlBavcnV91IXbnyRmDYR1TTV6iiR4rHcQBCLvy1
 yJbu67F2fSZbZ0QxUntTh9+VZdlzxG2b2Fc/yltuob3GtjSp3cPjJYQ4t4/kX+yX+Z8Swt2uH
 ys2NO5nD7Ricp1CXkv9mg+vW8YSUZDFnCW4jFPvqr/CQGPq1tG7J9/0xgCGjZhZr6yC+egfXR
 n5elX+ilLM6PIg5Ogkh/INB5ZJI=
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
X-List-Received-Date: Thu, 30 Mar 2023 21:10:36 -0000

Hi,


Daniel Kiper wrote:
> AIUI this [1] email presented some concerns.
> [1] https://lists.gnu.org/archive/html/grub-devel/2023-03/msg00022.html

This was about the trailing blank in the output of grub-fstest.

I decided to simply remove it because it is not expectable that any wrong
handling of a CE entry would produce blanks from the two filename
alternatives "ROCKRIDG.;1" and "RockRidgeName:x".
So i wrote in [PATCH 2/2]:

  +# Before comparing: remove trailing blank added by grub-fstest
  +output=$(echo -n $output)

(I remember to have found the origin of the blank somewhere in the deeper
levels of the code, possibly grub-core/commands/ls.c function print_files.
It did not look like it would be reasonable to ask for changing it.)


Have a nice day :)

Thomas


