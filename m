Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLACE-0001mu-Es
	for mharc-grub-devel@gnu.org; Mon, 29 Apr 2019 13:36:06 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43300)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1hLACB-0001k7-F1
	for grub-devel@gnu.org; Mon, 29 Apr 2019 13:36:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1hLAC9-0000ni-FP
	for grub-devel@gnu.org; Mon, 29 Apr 2019 13:36:03 -0400
Received: from smtp1-g21.free.fr ([212.27.42.1]:5072)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <julien.robin28@free.fr>)
	id 1hLAC5-0000lD-LI
	for grub-devel@gnu.org; Mon, 29 Apr 2019 13:35:59 -0400
Received: from [192.168.28.40] (unknown [86.74.176.27])
	(Authenticated sender: julien.robin28)
	by smtp1-g21.free.fr (Postfix) with ESMTPSA id BB953B00596;
	Mon, 29 Apr 2019 19:35:40 +0200 (CEST)
From: Julien ROBIN <julien.robin28@free.fr>
Subject: Re: [PATCH] arm: Align section alignment with manual relocation
	offset code
To: Daniel Kiper <daniel.kiper@oracle.com>, Alexander Graf <agraf@csgraf.de>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Steve McIntyre <steve@einval.com>, Colin Watson <cjwatson@ubuntu.com>
References: <20190427225542.15050-1-agraf@csgraf.de>
	<20190429090731.bbd5bszi7yve7l2u@tomti.i.net-space.pl>
Message-ID: <37f844f5-92b9-6578-b8bb-2f72f5c667c2@free.fr>
Date: Mon, 29 Apr 2019 19:35:40 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <20190429090731.bbd5bszi7yve7l2u@tomti.i.net-space.pl>
Content-Type: multipart/mixed; boundary="------------C1098477D8B73684D68F6FD9"
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 212.27.42.1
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
X-List-Received-Date: Mon, 29 Apr 2019 17:36:05 -0000

This is a multi-part message in MIME format.
--------------C1098477D8B73684D68F6FD9
Content-Type: multipart/alternative;
 boundary="------------61DF42B32640F3A9DA6F2B0A"


--------------61DF42B32640F3A9DA6F2B0A
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Seems that this patch is a step forward for arm-efi (32 bits), and=20
doesn't affect others EFI targets (arm64-efi, i386-efi and x86_64-efi=20
are still working fine, including the aarch64-laptop). So it's=20
definitely better than nothing. However, for arm-efi (32 bits), as=20
opposed to the previously suggested revert, this patch fails with some=20
QEMU firmwares :

  * --target=3Darm-linux-gnueabihf=C2=A0 --with-platform=3Defi
      o fine with u-boot
      o fine with https://efi.akeo.ie/QEMU_EFI/
      o *not running fine* with "AAVMF32_code.fd" available into Debian
        "qemu-efi-arm" package (buster and sid) : continuous rain of
        Exception messages
      o *not running fine* with recent versions of :
        http://snapshots.linaro.org/components/kernel/leg-virt-tianocore-=
edk2-upstream/latest/QEMU-ARM/
        Welcome to Grub! Followed by 2 exception messages

  * --target=3Daarch64-linux-gnu --with-platform=3Defi
      o fine with QEMU
      o fine with Asus NovaGo TP370QL (Qualcomm Snapdragon 835)

  * --target=3Di386=C2=A0 --with-platform=3Defi
      o fine with QEMU

  * --target=3Dx86_64=C2=A0 --with-platform=3Defi
      o fine with QEMU
      o fine with an Asus R510JK-DM086H (Intel Core-i5 4200H)

Screencap of the arm-efi error is attached, with a "Debug" firmware, in=20
case it's possible to learn something from the displayed error.
Instructions I followed to create the efi files, and to run QEMU against=20
an USB stick image containing those files, are attached too.
I can confirm that the previously suggested revert works fine with=20
arm-efi and the same firmware, _so the failure is linked to the new=20
alignment_.

May be something more in the code should be changed somewhere else to=20
follow the new alignment ? Or some differences between firmwares=20
involved in the test ?

Best regards,
Julien


On 4/29/19 11:07 AM, Daniel Kiper wrote:
> On Sun, Apr 28, 2019 at 12:55:42AM +0200, Alexander Graf wrote:
>> The arm relocation code has a manual special case for EFI binaries to
>> add the natural alignment to its own relocation awareness.
>>
>> Since commit a51f953f4ee87 ("mkimage: Align efi sections on 4k
>> boundary") we changed that alignment from 0x400 to 0x1000 bytes. Refle=
ct
>> the change in that branch that we forgot as well.
>>
>> This fixes running 32bit arm grub efi binaries for me again.
>>
>> Fixes: a51f953f4ee87 ("mkimage: Align efi sections on 4k boundary")
>> Reported-by: Heinrich Schuchardt<xypron.glpk@gmx.de>
>> Reported-by: Steve McIntyre<steve@einval.com>
>> Signed-off-by: Alexander Graf<agraf@csgraf.de>
> Reviewed-by: Daniel Kiper<daniel.kiper@oracle.com>
>
> However, I will apply this patch if I get some Tested-by and I am sure
> that other EFI targets are not affected.
>
> Daniel
>
> PS FYI, I am on vacation this week. So, I will take care about
>     urgent stuff only. Sorry about that.

--------------61DF42B32640F3A9DA6F2B0A
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>
    <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DUTF=
-8">
  </head>
  <body bgcolor=3D"#FFFFFF" text=3D"#000000">
    <p>Seems that this patch is a step forward for arm-efi (32 bits),
      and doesn't affect others EFI targets (arm64-efi, i386-efi and
      x86_64-efi are still working fine, including the aarch64-laptop).
      So it's definitely better than nothing. However, for arm-efi (32
      bits), as opposed to the previously suggested revert, this patch
      fails with some QEMU firmwares :<br>
    </p>
    <ul>
      <li>--target=3Darm-linux-gnueabihf=C2=A0 --with-platform=3Defi<br>
      </li>
      <ul>
        <li><font color=3D"#003300">fine with u-boot</font></li>
        <font color=3D"#003300"> </font>
        <li><font color=3D"#003300">fine with</font> <a
            class=3D"moz-txt-link-freetext"
            href=3D"https://efi.akeo.ie/QEMU_EFI/">https://efi.akeo.ie/QE=
MU_EFI/</a></li>
        <li><font color=3D"#660000"><b>not running fine</b> with
            "AAVMF32_code.fd" available into Debian "qemu-efi-arm"
            package (buster and sid) : continuous rain of Exception
            messages</font><br>
        </li>
        <li><font color=3D"#660000"><b>not running fine</b> with recent
            versions of :
            <a class=3D"moz-txt-link-freetext"
href=3D"http://snapshots.linaro.org/components/kernel/leg-virt-tianocore-=
edk2-upstream/latest/QEMU-ARM/">http://snapshots.linaro.org/components/ke=
rnel/leg-virt-tianocore-edk2-upstream/latest/QEMU-ARM/</a>
            Welcome to Grub! Followed by 2 exception messages<br>
          </font></li>
      </ul>
    </ul>
    <ul>
      <li><font color=3D"#003300">--target=3Daarch64-linux-gnu=C2=A0
          --with-platform=3Defi<br>
        </font> </li>
      <font color=3D"#003300"> </font>
      <ul>
        <li><font color=3D"#003300">fine with QEMU</font></li>
        <li><font color=3D"#003300">fine with Asus NovaGo TP370QL
            (Qualcomm Snapdragon 835)</font></li>
      </ul>
      <font color=3D"#003300"> </font>
    </ul>
    <font color=3D"#003300"> </font>
    <ul>
      <li><font color=3D"#003300">--target=3Di386=C2=A0 --with-platform=3D=
efi<br>
        </font> </li>
      <ul>
        <li><font color=3D"#003300">fine with QEMU</font></li>
      </ul>
    </ul>
    <font color=3D"#003300"> </font>
    <ul>
      <font color=3D"#003300"> </font>
      <li><font color=3D"#003300">--target=3Dx86_64=C2=A0 --with-platform=
=3Defi<br>
        </font> </li>
      <font color=3D"#003300"> </font>
      <ul>
        <font color=3D"#003300"> </font>
        <li><font color=3D"#003300">fine with QEMU</font></li>
        <font color=3D"#003300"> </font>
        <li><font color=3D"#003300">fine with an Asus R510JK-DM086H (Inte=
l
            Core-i5 4200H)</font></li>
      </ul>
    </ul>
    <p>Screencap of the arm-efi error is attached, with a "Debug"
      firmware, in case it's possible to learn something from the
      displayed error.<br>
      Instructions I followed to create the efi files, and to run QEMU
      against an USB stick image containing those files, are attached
      too.<br>
      I can confirm that the previously suggested revert works fine with
      arm-efi and the same firmware, <u>so the failure is linked to the
        new alignment</u>.<br>
    </p>
    <p>May be something more in the code should be changed somewhere
      else to follow the new alignment ? Or some differences between
      firmwares involved in the test ?<br>
      <br>
      Best regards,<br>
      Julien<br>
    </p>
    <p><br>
    </p>
    <div class=3D"moz-cite-prefix">On 4/29/19 11:07 AM, Daniel Kiper
      wrote:<br>
    </div>
    <blockquote type=3D"cite"
      cite=3D"mid:20190429090731.bbd5bszi7yve7l2u@tomti.i.net-space.pl">
      <pre class=3D"moz-quote-pre" wrap=3D"">On Sun, Apr 28, 2019 at 12:5=
5:42AM +0200, Alexander Graf wrote:
</pre>
      <blockquote type=3D"cite">
        <pre class=3D"moz-quote-pre" wrap=3D"">The arm relocation code ha=
s a manual special case for EFI binaries to
add the natural alignment to its own relocation awareness.

Since commit a51f953f4ee87 ("mkimage: Align efi sections on 4k
boundary") we changed that alignment from 0x400 to 0x1000 bytes. Reflect
the change in that branch that we forgot as well.

This fixes running 32bit arm grub efi binaries for me again.

Fixes: a51f953f4ee87 ("mkimage: Align efi sections on 4k boundary")
Reported-by: Heinrich Schuchardt <a class=3D"moz-txt-link-rfc2396E" href=3D=
"mailto:xypron.glpk@gmx.de">&lt;xypron.glpk@gmx.de&gt;</a>
Reported-by: Steve McIntyre <a class=3D"moz-txt-link-rfc2396E" href=3D"ma=
ilto:steve@einval.com">&lt;steve@einval.com&gt;</a>
Signed-off-by: Alexander Graf <a class=3D"moz-txt-link-rfc2396E" href=3D"=
mailto:agraf@csgraf.de">&lt;agraf@csgraf.de&gt;</a>
</pre>
      </blockquote>
      <pre class=3D"moz-quote-pre" wrap=3D"">Reviewed-by: Daniel Kiper <a=
 class=3D"moz-txt-link-rfc2396E" href=3D"mailto:daniel.kiper@oracle.com">=
&lt;daniel.kiper@oracle.com&gt;</a>

However, I will apply this patch if I get some Tested-by and I am sure
that other EFI targets are not affected.

Daniel

PS FYI, I am on vacation this week. So, I will take care about
   urgent stuff only. Sorry about that.
</pre>
    </blockquote>
  </body>
</html>

--------------61DF42B32640F3A9DA6F2B0A--

--------------C1098477D8B73684D68F6FD9
Content-Type: image/png;
 name="Screenshot from 2019-04-29 19-01-41.png"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="Screenshot from 2019-04-29 19-01-41.png"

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
rpAbv91L3nj4v7IsAzMWdr+6l/SSfa98xflB7fja5+Wex9bK8df+US4+ZID07Dtczvztz2Tc
Lmq6INdayKDTfiQXnlgq+/bvJX32PlTOv/FyOXL5dJn+sXnJPi7b97pI/vCT42VQz56y93FX
yE0/HCyf3f9PqUgMMramUlZUdZcDjhole/boLr32GCJHjD9bjuwVfT5q522b2O/f/IcsNjde
hH3c/KDvy7Un95PWifut+o6Tn/1gpMxJjgsAAAAAAAAA0HSE/koopcUBP5SHn39eXnihNv3v
1jOldzMVd2ox1t+xXP3VhzJr/WK554z+xkXv3nL47z6SqhXLZLn1g86pJsXu1wsvPCePXTFC
WiTi2+fNli+q95SRB3RWA60t12aolA5pWdfH2qRq2nG/dtGMR0+1lapqdV5M1n/ykFxz1jEy
bK9+0rNHT+m+5yXynw1fy4pVMWO9ZtL9gGHSq0gvF0nPAw6QbmvmyGcra6RZ/7Fy3hHL5eaT
DpGTLrxKfnfHk/LOsq1G+fSSsvO2fV6evflU6V60Yxzh97Ez+rpyalwle+8tXYztXrz3PtI9
Oa4d65FIJBKJRCKRSCQSiUQikUgkEqlQk5bSn+Cr34rYe9/Bst/g2jR4wK7SKhnzFI9JrPn+
cs1ri6Ry2dJ6afEbP5MDMvC1RXa/9hu8r+zds4MUJeMiLaVlvXZaJJaLjHiObH1TbrjgOqno
/yO5/5WPZN7ixVK54F45o2NcakJ+8qRIDaLFAPnWvW/IjId/KWcMaSVfPfkrGX/4WLnx7U21
K0Ww87YdLPv275LYooYI+3h7zfbkvaSaalE5zrgAAAAAAAAAAE1G1n/Donn//WTf1nPkpZcW
StC3R2VD890HyZ4t58nsL43vGNr+lXz6ZbX+wIOLZtI8sWVq7IvpGVaz9EP58OtBMv67Y2VI
j07SqlmR1MybLZ9ttnsWk+Xvvy+L6yYxYrI0sbyieC/Zc7fkLixqJ71HjpHzL/+t3PnUk/Lz
/b6Ufz31YYP8FkT6+zgmKxLjWFhXqEYWvfte/XEBAAAAAAAAAJoE56qw20cwdkrO6glescQ/
bsvS6QT5wXf2lk9u+p6U3f+GfLZwscydVSHP3vtbKbvrQ6nWZdJNqqlNy+TzWZ/IJ58YafYS
2RBLRDsfJxNPbiVP33SrVKypkXhso3x6/2R58IuY6qCTdD07xtBKevTsIms+eEPeXbRSvl69
LpkfPalG9P1mu/WX/u3myesvfSmbE8s16z6UO39zr3xW1w9dpkhazLlXfnrTC/LZ0qXy+Qs3
y5W3fiJ7nnu2lLaIS/WnD8tvb5omr3zwhfMj4V/OeEZenddC+vXvKc2MelJOapsoO8Xq54fe
x06ZHWNzxvXlfXLNTc/Xjuv5m+Wqv82WvZLj0uuRSCQSiUQikUgkEolEIpFIJBKpcJPWAH/G
3kaGXj5VHrn2AFl89yQ56bDD5PgzJ8kf/rNCevTvmpEObH//VjnrhBPkuON3pBPG/0nedr5b
qJMc/at75Bd7vS6XHjFCSg87WX7++fFy4QntfL4SqqWM/HaZnCrT5LxDD5D9hp6RzM+wjifI
dbecIzV3jZfhBxwsh5/2O1k89vsytpPds2bSc8KVcsqq2+S8ow+R4yc9Ls3PvE3u+uF+zlcz
FbVrJ9s+vFeuOX+sHDrqIDnxssec+J8n9muIHZyQ7j5W4/qJfPPrv9aO64dPSAtjXAAAAAAA
AACApqOoomJ6vHev/ZOLQAOJr5R/nnuI/H3Iv+Tla4ZKBn7KBAAAAAAAAADQCC1e8pGUlU0O
N2HRs1fv5L2dLV2yOHmv4fn1S8tl/5R83XZBwmxbLa1xMGEBAAAAAAAAAEhIacICyDgmLAAA
AAAAAAAACfUmLHr1HJLMBgAAAAAAAAAAaDhLln7sTFg0zG8yAwAAAAAAAAAA+GDCAgAAAAAA
AAAA5JzzlVBVW9smFwEAAAAAAAAAABpOqzZbdvyGxR4DRiWzAQAAAAAAAAAAGs5Xc2fumLAo
LR2TzAYAAAAAAAAAAEjN16tWysKFC+Xtt9+S1V+vTua6a968uXTpsquMHDVK+vbty4QFAAAA
AAAAAADIjPffe1defOF5GXfyKdJ/wB61mfGYxOJxiSdSzfbtyfsx2bB+gyxcsEDefrtcjjr6
GKnevtyZsOBHtwEAAAAAAAAAQCQvPP+cjBw5SgbuuWdiKS41Ndtl+/ZEqq6W6qoq2bp1i2zd
slm2bN4szZoVSd9+/WTAgP7y/PPP1laQwIRF3mgjh131gNx+0WBpnsxpWoqk0zHXyj//dqHs
2zQ3QHgtDpDv/OhY6VyUXAYakRbDLpF/3DNJRrRMZgCow+OjADXfVy7828Mybdq0RJoqVx/Z
PnHGYwiKB4laHjkW/vyf5wcUsqLOQ+Xsn0+Rex58RB555A757v4tkpH6mvX6pvzugRtkXEl2
LmOkW3+uH59htx/SE7R9Xfc/r88BGu76V1r7D6HlZPvx+KqTr8evmpwoPeggicVqP1ERxv77
D5Oa7TXJpbybsGgpuw09RS79xc3y93sekPvuvEV+dv4h0kNv+OZdZdQ5P5Wb7nxApv7zLvnL
L74tR/ZpnQyGU9T5WPnZA3+RcwdyVTxI8z7j5Q/3/05O7d2sdrtNTTwZPPKIPPTPe+T2P/5c
vj9uiOzawJuxIfefOf7aDL/jr6Uc+KMH5BHnCdNMU+W644ul+PjrZOq0R+Tv3xsmukTzgefK
nx+aJg9NPl36tj5ILp86Va49ptOOJ9qWI2TSvVPlF6N35eQmQ3j8uymSXYKOzwy+UsRXfyYz
3pgtX8eSGSnI3/3XXAZfdLs8XO+x/3C9E/BmfY6Ui678hfzx9vvkoUemylWHt01GEoo6yl7H
Xyhlv7tV7rxvqky9569y44/Hy7CGfoINwOMn+/weH2z/RqrmU7nn0rNkwtnXyX9WuOzYoHiQ
qOUbveayxzl/lqm3nC17NNBDY6fzwwYS5fUzkrw+//Vrf5dEeX2OY8cfkX98b6i0SJQffund
O5efeo0c1SGFs++i7jL2N/cnts+f6z9Htz5UrlTvn1SdifdQD973d/nTtRfKUf3aGn1L//zL
eV3wfX8WsH2a7yFn3/JQMu8ReeTB++Tvf7xGzj+sV21/WobZPy2k6/DT5Uc33Cp3/3Oq3Pt/
N8nPLz5O9mifwvaTZtLn+HPlpF3ekVsuu1guuvBHcu+s7clY45Czx6cjv7df4z9/Cd6+rvu/
Eb4+5+r1LbvS3H8ILcr2S/v5Ierjq6idDD71J/KbW/4u9019SKbee7v84apz5MCS5MXnjLw/
by67Dh2feH38q9yTeH28/86/yK++dYB03Onlsa3sc95NMvURfe6Smnw9ftUkRZs2bdS92owQ
WrRoUW9yI4+eiZpLydE/kl9etJcsfeZmueq758vFZXfIJ73Ok6vOGiStEvF+37xSLju+vbx/
96/lmutuk5e2jZLvlZ0jg9U2QIa1laFjj5Mu7z8tLyzRR361vH/v1VJ23WS56/kl0uPkn8qv
v19aoH/pb48/3PFXM+ff8pury6SsTKdr5Y7y9c5DNL7+a6nZ/2AZ7LwDaC4DDx4prdaskdDP
K616yaHnXys33X6FHHPQBXLz326R31x2vPRtrOd+yCuRj8+Qaha+LHff9aLM3zFxXjC2f/xP
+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
fr9y569rq032V6Kl/PrbYqHM+Som/Qb22el5qmi3AdK/QyI+N+jPmYO2b/j3N+78938q2yc6
t9e3NjLk3Cvk/L2WybTfXClX3/yStDkitcdHMP/XP39Bj5/c7r/EkSbBr79hr0+5yf31heDt
531+mInrM5lTJC069pPDjthP2q2eK/PWuA2mKLX35y0Gyr57VsvnS3aVs3/xF7nzrjtlym9+
KCfv2zlRU1JRZym94Hzp88Zd8p+FqZ9XBm1///0b/vGdSR+8+46sWf21DNp3sCxfvkzmz52X
jLhL4WmuSDru2kVarJsrH3++TFavXi4LZr0uT742t/YEtuW+8o2TesnHU/8mT707T5avXCqf
vfiAPP1VXzn0oN71XiiKZJY8effz8sWabVK1abnMnvmVdBpYIl998oVsa95PTv7xRbLngmny
pxv/Ki/JQNmrQ3Np3qmzdJAtsnGTMZcW3yjrN4l07NQxUWeRdDtirBwkr8mdf31a3l+wQlYt
nyfv/fdBef4ro4yX5gPl8CN6y+L/3idPf7REVi77TF6493H5pPMhcvT+6jPP4evfeXyzZGVR
UP21Yl9Nlwf+N1uWrVwk70x7RN7YMliOGLWbFKWwfd0UdR4sp/zoBrntrnvkjpuulW+fOFR6
tm8l7brvJyeefoT0NI6Eos4HybgjW8qMp18X54MjXqoSD9aNRVLcZRdpFti/gOOnjpqsuEh+
fsmOyYoQTwch9l+t7bOeladnb5BY4gVs6SvPyFtVw+SIkcaTRoLb+Jt16ORy/G2SDXXHX60W
Q78rdz5inFA8pL6PT2/cxJuID8vliz2PkAnHDZOVb8+U1aEGp1TJl7O+kPaHnSMTjxsku7Vu
IS3CvI5pzfeQww7rKQum/1Oenb1MVix6Vx6d9qas1pMdIY6v+Pqv5JM5i+WT2Ytk+8rP5ZMF
S+TTzyulzW67SbtU+uIq4PiIr5OZr30krUcdlvzIfJF0OOAwGVo9U17/UL1FCnt8ecj6+GOy
5NUH5ZEX35M5i5bLqsqv5K3HnpM5HQfJPj3rP3pdnz8S+ym721+JcHzGKqXi7YXS68BRyeeS
xAna8ANl7w0zpXxOai++XuPPtmjbNy5rP50u9/ztL/KnX/1S/njfDNk25Fy55oox9Z5bQ2u7
l5xy8n7y9cv/kYrUz549VX/6nDz16TqpiW+VBTNmysJ2u8uArokORnx9Ccuz/ZDP37nsv+/x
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
Sj8beowNJcy2zBX7eUgLen4Kkkr5VOoO234qVPu6DzZ7HFoq4/MSZSxR20+lfDpjAwAAALAD
ExZAE6TeRHu9kdYxM4Xltr6dp5fNlEl+9QctKzrPL2beN9cJWtZ0vh0z84LW0flu60Rh1u9W
t188aLmh6bb1xaOwzPVTLWsKaj/d/kWl94tu32TG3NYJikflV7+9rPjl2fmKGXNbJyieCl3W
3r+ZOr40XYfZX31fL2tmvh238+x4JphteNXvFwtilnWrwy8etByVW32ZbsOWat26P2ay+cWi
cKvTzlPHeiYeM27CtA8AAACgYTBhARQo8422+QbfLU8zY+aFgbBv2O317bZSqd+MhxVUv12n
vazoPJ1v9s3Oc1vWeYq9rLnlKTpf1WeW1fXb7dj9SIUqa5e367fzg+JmnmIvm3QZL5mKe7Wf
bVH7H4Ues9fYg/aJiuuk6PygeFSZql+XswXVn6n2FbOuTDL7YvfL7q+9bObrpNj1KGaeWzyI
KmO2p5jLfu3rfD/p1B8UN/MUezkVuk6T3Z7Zrs2tfKqC6rfj5rJOit0Xt/pSZdep2O3Z/cuk
qO27lQcAAACQOUxYAAVKvclO9QKAvb5i1hOGXYdbWRXTKZMy0f+wfUulznxkbpdM74dc0+PJ
5T4KajvbfUunfrfjQeX51RUUT4d+/DXEcenW/6jt63KZ3i6KWadf/VHa1mWj1qGTnzDruEmn
TD7Q/c7mMaIE1a/ydfITZp1M0m1le/t4yXX7AAAAAGoxYQGgHvMNu37TnmmqDTtliq4rnf6b
FynC9inT/W8qgrZZunFzH+Za1DHmgu5TOo+fTFF9sFNDitJ+Ph1/Sqr9b0z0uHJ1nPqJus2j
lM+3Y9BNrvuWy/0DAAAAIBgTFgB2ot6M6zfkuboYpNpNt+186D8aXr5eqGtsxyCPn/Tk6/GH
poNjsJbaDjx3AQAAAI0XExYA6thv8oMuWup88+KInedVVlPxoHXCsusK04dMtu8m2/XnO3P8
9v6w86PG3ah19Hq5kMu2U2VvK3t7u7HLpEKXC7v/0tn/Qcz63QTFg0QtX+jyffu49c/rcRHm
+LTzzDrClNfC1J0Jqk5db1huY1PCjM/OS7VtP1HbD1Ne84sBAAAACFZUUTE9Xlo6JrkIoDEq
KSlxbqdMmeLc2tzekCsq335jbca1MDHF7U16KvVnQtj6zfXc+quofLP/dt1+/faqX/Grx2xP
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
AAAAAAAAAAA5x4QFAAAAAAAAAADIuaKKiunx0tIxyUUAjVFJSYlzW1lZ6dwGmTZtWvJerQkT
JiTvZY5qIxv1hhXUvt4GDdlHe7trudhO2R5/LravydzWme5DmLrVOrkauxez36Z862cYUbZv
useG1/ZTVD1B2zfd8opfHfYYzHXsmBI1DiD/pHoeCAAAAGTLxOunyvhxo2Xd5mqJxeJSk0yx
WEy2VtU4t05+XOWpWEy6dGgt5eUzZNLYYikrm8wnLICmyLwIlY0LUn4X3hpCrtv///bup1ey
4zoM+J1IFG2HikRasJ9hQJt4GViR5YyQnWw4JkCQKwJa8hNwPQgSgIsgyIJLLhyvbXCjD8AP
YEDU4AmC4sCADTvyQgvrGYkS0KaGoxm+fmG9eUc6LNa9dbv79us/7/cDLrqrTtWpqtvdo7m3
OFdj6vMe5UOd77GK87mr89v7zfj+7dY2813iuxHnLh9RH3J9PWaR47WI1fGcJ8fzGnrr2zYO
AAAAu2bDAriT8g2/u2jX6z+U83uXP2M+rb4ZH6/7vCmfv5/l/Tbf1976to0DAADAbfBIKDgB
mzwKoL45VeS6fJOq1Sbr3diq42P5c7yoy0VrjLp9LfcvWmOHOflLeSrHlJyjGCtnc8ev6+rc
odU35FjIbXrxYtP8ESvlqRw9OU+tHj+3qfvNydPqX2v1H9PK0ZpPbrdJ/lbOoh6/zl2P2+tf
1DmmTI3fyl3MzV/Ptch1m8RrdZupcnk/lauo28f7cJtx4HB5JBQAAIfCI6GARcVNqXKTqrzP
5fwasTqe64pWuahvgkW5Z9vxQ6uumJO/KOVWfB2lTytvEblb9cVYOct1dTz61XLeOIqo78VD
1Nd6/XO5FZ8jt231i7yb5O7JeYu63BNziX7RN9cXpdyKr6P0qfMWkbeVO7cvR92/jtf1c0z1
zfVFXV5Ha071mHk9WanPR0uOteY41i+r++f5bZt/2zgAAADsig0LYLZ8wyyUutYNs55N+rRs
Ov6+xbxbcy/nN44xU2uO2FSblmg/9vn24ocgz6U1rznn9i6Iz60+R0ucn21ybNN3CXE+Yvx8
fvI5i6NozXVOfEpr/FzXyw8AAADHyoYFsJZ8k2yJG2X5xhvPxDnJx5hefF2Ra+zz7cUPWcx3
6XN2KpY6P9E/H3Pc5uez6/xzjM0hn4dN9fpuGwcAAIBdsWEBrK3czIobWsd205q+3ufr84fl
+A0BAADAL9mwAGYrN9byzbU5N63rPkvr5d/1+Lt2m/Ovx6o/316cz6rP2V2z6/Wvk7/1fS6i
vqjrcu7yPpeXsGS+3vq2jQMAAMBtuHd+/t7V/fuv3BSBY3R2dnb9enFxcf3aEzeiQr4hVd+k
GitnrRtaud1Y3zn9lhw/TM2jl39sPq051KbGDVPj9/q35jJVF6ZixTrxYon8UVeXe6bGLnK8
xMbGK1rxojdGUeeZq85dtMaOutb8xmwy77HxspynF+/pjR/qdusY69saq67LfcNUrOjFi948
wtT4Ibfp5dgkDhyedf8eCAAAu/LGW+8Or7/28vDBo6fDanU1XN4cq9VqePzk8vr1uv6q1JXY
anjpheeHhw/fH9589cXhwYO3bVjAKXChCty2qRvrANwefw8EAOBQLLFh4ZFQAEBX2aDI//U9
AAAAwNJsWAAAXfEvKfLGhX9dAQAAACzJhgUAMEvZoMgHAAAAwJJsWAAAAAAAAHtnwwIAAAAA
ANg7GxYAAAAAAMDe2bAAAAAAAAD2zoYFAAAAAACwdzYsAAAAAACAvbNhAQAAAAAA7J0NCwAA
AAAAYO9sWAAAAAAAAHtnwwIAAAAAANg7GxYAAAAAAMDe2bAAAAAAAAD2zoYFAAAAAACwdzYs
AAAAAACAvbNhAQAAAAAA7J0NCwAAAAAAYO9sWAAAAAAAAHtnwwIAAAAAANi7e+fn713dv//K
TRE4RmdnZ9evFxcX16/Fd77zneHb3/72TemXSn0tt5uKt2KhtBmL9/IXrbmOqXO0+pY26+Rc
x5zxN9E6N7tYw23Mf1fnfhtLzi9ytfLMGWebuRz6ed6Vu7LuY1hnzHHT+ZX+26yt13/b+d11
re9gq66W24RD/Ax6359j1Pp7IAAA7MMbb707vP7ay8MHj54Oq9XVcHlzrFar4fGTy+vX6/qr
Uldiq+GlF54fHj58f3jz1ReHBw/e9i8s4BTFTYP65kGUy4V6HEXdfiwe5SLHw1i8nsdSWnMo
6vUsqT5HxVLj5LUsnTvLc1/SLnIu6bbmN2ecbeZy6Od5V+7Kuk99ndv+mbaLPxP5tNZ3sPe9
rP+3Mdof2ufl+wMAAIfPhgWcmHzToNj1xXnvJkZL7rNJ/ym7XH+du1h6/tku1rALd3F+5bPZ
5Wd/TA798z90x3j+Dv377/d5+5zz3fDnKwAAd5FHQsEJiEcBvPPOO9ev+aZBXOxGXV2urRMv
7+t2c8frjTNlnZy5rvW+iPZ1XZ2vLtfm5p/KN9VmnfZZbp+18q1rbPxSbuWfml+ObdK/pc5R
92/lrtvW+XOOsbHH+hZz5pBN5ZiaW9HKPVU3d/yQ+2+bv5WrmJNv6fwhx4qp/EUvXstzynr1
2dj4pX4sT0ur7VRdMda21SbXZTnHlLn9x+ZX1DlyPGKlbixHaw5LxZcYv2dO/7pNa/yoq8vZ
VKyllzuX432R8+f6UPevLZW/qONjsTxGblOr20yN75FQAAAcCo+EAtaWL3ynLn7H4mEqVuT+
Uxfkt6m+6K/LWa5rxVtyvvJ+Kv8m6nzxWtfH2EuPX6vHz0qsHn+d+eW6TfoXuX2t13dKK99c
U3Nad30t2/Rdd/zcfo5e/l65NtUvjqLVrhUvor4V6+XvxWu5/Rzrjr9u/rnG8tXzaZVz37rc
M7f/VM7oE21ibkWua7Wp17F0vFfu9e+Z0z+36Zlqu06eufJ8y/tczq8Rq+O5rmiVi3ruc/MX
U7Es1/fa1LnmjgEAAMfMhgWcoHIBG0dL72J3zsVwxMf04rvUW38xNb+I7XMNY2JOsbbWHOes
f1tT4xfbnLvoO5Zjzvp68ysiNpVnSb05teZT6qbWUCt949jUnBwRG5vbNuMXvTW3xo/3eexS
18uVlb5xzNHKPydHxNaZW5iTvyX3q4+lbbuu+ljKLnJOaX0/5pjqM7aGXF8f2VR9MWe+U23H
YjFm61hCjJfzlbo566lN9Zma91QsRO7eGEWrzZwxAADg2NmwgBNULnLjmBLxsQvfufExvf67
UsaNo2duu2OS17+L9cXnuXTeueq11fPY9/y2EXMua1j3d5PXvc3ao38+sts8v63xp0TbUz5/
de65eVr94tiVdfLn+dTHEpb6fG9Ta65Rl4+x+jiyXnwbU9/tesx8LCVylXnEXLbRml/U5aNY
6vs1dQ6LyJ8PAAA4NTYs4A7pXcT34mM26XNK7tL6Y62HepPk0Oc3R74JdWjfrUM5v1Pnx/mD
3Wr9vg7pz4ZD/f33+PMBAACesWEBbOXYbghsY+omzS60bl7Udb3xS3ypObbms295fYc4v3Xk
tRRzP+O56nxzzlee05z2Rd1+V1rryWMuff5a6jFrOR6vvfO3jt7462idz2LJ+da2nf+2/Xdt
1/PbNv82/ef8vrad3zrqsW5jftv2zyLPOr+3JccHAIBDcu/8/L2r+/dfuSkCx+js7Oz69Z13
3rl+zRe89UVw6+K21T6bc+Ff2uR43WdqjBybY6z/1Filrjdur3+YylPHirF4qc/55/adquvl
KOo2dXxM6TfVNuet5zNnfnXbYt3+uW/LVP8ix0t9PX5R56jHnIr38td9iyXzF3WbbGr8Eqvb
1/J4vbFDzp/VY+V43WcsRzF3/KIeY8n8JZbbjqlzzM1f9OJz5BytvmPzm5p3rTdGz1T/qXnU
/aIcbeaWs7H8YW68juV+oZe/Z535lfoo5/dF9BmL1/IYU6bGL1pj5Ny9eKjHKeq+vX5hbPxS
H+X6fajjOdaS84foE38PvLi4uH4FAIB9eeOtd4fXX3t5+ODR02G1uhoub47VajU8fnJ5/Xpd
f1XqSmw1vPTC88PDh+8Pb7764vDgwds2LOAUuFA9HK2bEsBhuEu/T38WcWp8p8f5eyAAAIdi
iQ0Lj4QCADhy5WZu3NAFAACAY2XDAmAh+WahG4dwWE799xn/1XlZW6zPf4nOqTj13y8AAPBL
HgkFJ8CjAAAA7iZ/DwQA4FB4JBQAAAAAAHASbFgAAAAAAAB755FQcAJajwLIz3jOzzYPY882
bz0bepPnoJc8Sz8/fey51eusbxv1+FNjRNvcZtfz27XW+d90Hbs8F3NylzZ1rLW+cGifV2v+
WaxlyXm3cu5inCJ/FnXuqdg2ct5iKvfUuSi2nVfJteTa5qjXX2w6hyXPRW1O7tb5a60v3Pa5
7mnNP4u1LDnvVs5djFPkz6LOPRU7JFPnK5u7vlbf0GpX5/VIKAAADoVHQgGj6ovZolWX5Qvh
OIqpC+mWaL9uv548/9b8cnwX6vHXtev57Vpr/Zt8xvXntcvvScvYePX6enn2ZenzdYimzv2u
Ppf681/XUvOKz/e2P+fW+jeZQ/TZJseU3nkeG69eXy/Pvtz2574PU+f+UD+XrP6OF7kujiJ/
nnWblrp/LervwvcEAIC7y4YF8AtTF8lTxi7Ii1O4qN5kDZuey0M0tv4lPuNDP0fH+hme0vfv
EC15fvPvJ95H7m1+W3P5fR+fMu9jnfuxq3+jofeZjPULvf5ZtLuNPx8AAGAfPBIKTkD9KID6
IjZfBNcXzVMX0b0L7CK3abUfi8f7ItrXdb18xablotTV8VovX0s9RpZjRY7n3GM5tumf46FV
l9XxueWszj01Zt0/t+mNnbVide4wNkZ5PxYLdV1rjFb7rO5byrndVO4i5y9afcMS4+ecdV2d
f6xtK3+YyhHqcUPdt4g2c8Yfy5uN9S3q8afyFK05jc2n9b6I9nVdK1+tbjO3nNX5p8at++c2
vbGzVqzOHcbGKO/HYqGua43Rap/VfUs5t5vKXeT8RatvWGL8nLOuq/OPtW3lD1M5Qj1uqPsW
0Wbu+FOm8oexudXqdnP7ZVN96phHQgEAcCg8Egr4jHUuite5GG5ZZ6wi2tX9opzlurF4nadW
x3O5HOv2n2tO+2gTYxR13VibOIp1+6+jztOT28dR5PHH3oepvtvKeYu6nI3NrYhYvNb1kXeq
fSuey2PxqCvqcmjVFduOH0o5jlr0a/XNdWNt4n3E1pH7tvL3ynNFvylzctfz6Fln/rlubA7r
jp/bx1GMjdUad6rvtnLeoi5nY3MrIhavdX3knWrfiufyWDzqirocWnXFtuOHUo6jFv1afXPd
WJt4H7F15L6t/L1yTy//Ouo5ZCWWjzFTOQAA4NTZsIATss4F7lTbOXl6/eMYM5U7Yr02cbTM
WcOUbfvPEblb52lqXXFM2Xbe26x/ao45Xyv3VN/bNLbuqI/59c5PiddtDmWNm4o1tda+zdqi
TyvvOubMYdsx5ogxWvOYWuu284/YVJup8Xum5pfztXJP9b1NY+uO+phf7/yUeN3mUNa4qVhT
a+3brC36tPKuY84cth0jjJ2HKb11Rs6It9bRywEAAKfOhgXwKXMulNe9IJ8yt91tOqSbBfn8
5HnNnds6bcO2648x8zHHJuvbpV3NIdaXj1NwKJ9fPq+9ufTiu9D7fcWc5sxrbrvM7/uZXc0h
1pePU+D33bftb6tYIgcAABw7GxZwR8XFcFwcF3MulI/lYrq1vjk2Wd+6YxyyY/l8b9Mpfb6s
b8nPf9+/L7/vz/L7Zgl+WwAAsBwbFnCHxYX11A2bEov4sV2Qz1lftsn65uY+Buuuf0770uaQ
z1FvfnUsynO/W3Py93JM2bb/qVvi/C4lcq3z58uS1h1/TvvSZslztLTe/OpYlP2+j8Om52du
v1a7ud+NYu4464qc+/qzBAAAdu3e+fl7V/fvv3JTBI7R2dnZ9evFxcWnLo7LxWy+sK1jxVi8
FvHo15Jzhan8da6l+hcRq3PWOYocq3Nmrb4h96vbTcWKsbm15pLblHiU8/vQ659F/1af0Opb
t++16c0xx2NO8b7oxYveGEWdp6j7Zb2xpnK02mfrxENuV8frHJuMH3W5XMeKsfZFq8/cctHq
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
--------------C1098477D8B73684D68F6FD9
Content-Type: text/plain; charset=UTF-8;
 name="grub-efi-esp-arm-intel-32-64-test.txt"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="grub-efi-esp-arm-intel-32-64-test.txt"

I2FybS1lZmkgYnVpbGQNCmNkIGdydWIgJiYgLi9ib290c3RyYXAgJiYgLi9jb25maWd1cmUg
LS10YXJnZXQ9YXJtLWxpbnV4LWdudWVhYmloZiAtLXdpdGgtcGxhdGZvcm09ZWZpIC0tcHJl
Zml4PS9ob21lL3VzZXIvRGVza3RvcC9ncnViLWFybS0zMi8gJiYgbWFrZSAtaiA4ICYmIG1h
a2UgaW5zdGFsbCAmJiAvaG9tZS91c2VyL0Rlc2t0b3AvZ3J1Yi1hcm0tMzIvYmluL2dydWIt
bWtzdGFuZGFsb25lIC1vIGJvb3Rhcm0uZWZpIC1PIGFybS1lZmkgLS1kaXJlY3RvcnkgL2hv
bWUvdXNlci9EZXNrdG9wL2dydWItYXJtLTMyL2xpYi9ncnViL2FybS1lZmkvDQoNCiNhcm02
NC1lZmkgYnVpbGQNCmNkIGdydWIgJiYgLi9ib290c3RyYXAgJiYgLi9jb25maWd1cmUgLS10
YXJnZXQ9YWFyY2g2NC1saW51eC1nbnUgLS13aXRoLXBsYXRmb3JtPWVmaSAtLXByZWZpeD0v
aG9tZS91c2VyL0Rlc2t0b3AvZ3J1Yi1hcm0tNjQvICYmIG1ha2UgLWogOCAmJiBtYWtlIGlu
c3RhbGwgJiYgL2hvbWUvdXNlci9EZXNrdG9wL2dydWItYXJtLTY0L2Jpbi9ncnViLW1rc3Rh
bmRhbG9uZSAtbyBib290YWE2NC5lZmkgLU8gYXJtNjQtZWZpIC0tZGlyZWN0b3J5IC9ob21l
L3VzZXIvRGVza3RvcC9ncnViLWFybS02NC9saWIvZ3J1Yi9hcm02NC1lZmkvDQoNCiNpMzg2
LWVmaSBidWlsZA0KY2QgZ3J1YiAmJiAuL2Jvb3RzdHJhcCAmJiAuL2NvbmZpZ3VyZSAtLXRh
cmdldD1pMzg2IC0td2l0aC1wbGF0Zm9ybT1lZmkgLS1wcmVmaXg9L2hvbWUvdXNlci9EZXNr
dG9wL2dydWIteDg2XzMyLyAmJiBtYWtlIC1qIDggJiYgbWFrZSBpbnN0YWxsICYmIC9ob21l
L3VzZXIvRGVza3RvcC9ncnViLXg4Nl8zMi9iaW4vZ3J1Yi1ta3N0YW5kYWxvbmUgLW8gYm9v
dGlhMzIuZWZpIC1PIGkzODYtZWZpIC0tZGlyZWN0b3J5IC9ob21lL3VzZXIvRGVza3RvcC9n
cnViLXg4Nl8zMi9saWIvZ3J1Yi9pMzg2LWVmaS8NCg0KI3g4Nl82NC1lZmkgYnVpbGQNCmNk
IGdydWIgJiYgLi9ib290c3RyYXAgJiYgLi9jb25maWd1cmUgLS10YXJnZXQ9eDg2XzY0IC0t
d2l0aC1wbGF0Zm9ybT1lZmkgLS1wcmVmaXg9L2hvbWUvdXNlci9EZXNrdG9wL2dydWIteDg2
XzY0LyAmJiBtYWtlIC1qIDggJiYgbWFrZSBpbnN0YWxsICYmIC9ob21lL3VzZXIvRGVza3Rv
cC9ncnViLXg4Nl82NC9iaW4vZ3J1Yi1ta3N0YW5kYWxvbmUgLW8gYm9vdHg2NC5lZmkgLU8g
eDg2XzY0LWVmaSAtLWRpcmVjdG9yeSAvaG9tZS91c2VyL0Rlc2t0b3AvZ3J1Yi14ODZfNjQv
bGliL2dydWIveDg2XzY0LWVmaS8NCg0KDQojYXJtLWVmaSB0ZXN0IDoNCndnZXQgaHR0cDov
L3NuYXBzaG90cy5saW5hcm8ub3JnL2NvbXBvbmVudHMva2VybmVsL2xlZy12aXJ0LXRpYW5v
Y29yZS1lZGsyLXVwc3RyZWFtL2xhdGVzdC9RRU1VLUFSTS9SRUxFQVNFX0dDQzUvUUVNVV9F
RkkuZmQNCiNyZW5hbWVkIFFFTVVfRUZJX0FSTS5mZA0KcWVtdS1zeXN0ZW0tYXJtIC1NIHZp
cnQgLW0gNTEyIC1uZXQgbm9uZSAtbW9uaXRvciBub25lIC1wYXJhbGxlbCBub25lIC1MIC4v
IC1iaW9zIFFFTVVfRUZJX0FSTS5mZCAtZHJpdmUgZm9ybWF0PXJhdyxmaWxlPS4uL2dydWIt
ZWZpLWVzcC1hcm0taW50ZWwtMzItNjQuaW1nDQojV29yayB3aXRoIHUtYm9vdCBhbmQgYWtl
byAtIHByb2JsZW0gd2l0aCBvdGhlcnMNCg0KI2FybTY0LWVmaSB0ZXN0IDoNCndnZXQgaHR0
cDovL3NuYXBzaG90cy5saW5hcm8ub3JnL2NvbXBvbmVudHMva2VybmVsL2xlZy12aXJ0LXRp
YW5vY29yZS1lZGsyLXVwc3RyZWFtL2xhdGVzdC9RRU1VLUFBUkNINjQvUkVMRUFTRV9HQ0M1
L1FFTVVfRUZJLmZkDQojcmVuYW1lZCBRRU1VX0VGSV9BQTY0LmZkDQpxZW11LXN5c3RlbS1h
YXJjaDY0IC1NIHZpcnQgLWNwdSBjb3J0ZXgtYTU3IC1tIDIwNDggLW1vbml0b3Igbm9uZSAt
cGFyYWxsZWwgbm9uZSAtTCAuLyAtYmlvcyBRRU1VX0VGSV9BQTY0LmZkIC1kcml2ZSBmb3Jt
YXQ9cmF3LGZpbGU9Li4vZ3J1Yi1lZmktZXNwLWFybS1pbnRlbC0zMi02NC5pbWcNCg0KI2kz
ODYtZWZpIHRlc3QgOg0KI2h0dHBzOi8vd3d3LmtyYXhlbC5vcmcvcmVwb3MvamVua2lucy9l
ZGsyL2VkazIuZ2l0LW92bWYtaWEzMi0wLTIwMTkwMzA4LjEwMzMuZ2UyZDNhMjVmMWEubm9h
cmNoLnJwbQ0KI0V4dHJhY3RlZCBPVk1GLXB1cmUtZWZpLmZkDQpxZW11LXN5c3RlbS1pMzg2
IC1tIDIwNDggLXNtcCA0IC1MIC4vIC1iaW9zIE9WTUYtcHVyZS1lZmkuZmQgLXZnYSB2aXJ0
aW8gLWRyaXZlIGZvcm1hdD1yYXcsZmlsZT0uLi9ncnViLWVmaS1lc3AtYXJtLWludGVsLTMy
LTY0LmltZw0KDQojeDg2XzY0LWVmaSB0ZXN0IDoNCmFwdCBpbnN0YWxsIG92bWYNCnFlbXUt
c3lzdGVtLXg4Nl82NCAtbSAyMDQ4IC1zbXAgNCAtTCAvdXNyL3NoYXJlL292bWYgLWJpb3Mg
T1ZNRi5mZCAtdmdhIHZpcnRpbyAtZHJpdmUgZm9ybWF0PXJhdyxmaWxlPS4uL2dydWItZWZp
LWVzcC1hcm0taW50ZWwtMzItNjQuaW1nDQo=
--------------C1098477D8B73684D68F6FD9--

