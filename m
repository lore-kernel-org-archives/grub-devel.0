Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHDFc-0001Gi-BF
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 03:41:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHDFb-0001Fr-8D
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:41:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHDFZ-0001Ff-Qd
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:41:06 -0400
Received: from [199.232.76.173] (port=34355 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHDFZ-0001Fc-O1
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:41:05 -0400
Received: from mx20.gnu.org ([199.232.41.8]:43336)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fzielcke@z-51.de>) id 1KHDFN-0004RL-4K
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:41:06 -0400
Received: from moutng.kundenserver.de ([212.227.126.171])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KHDFH-0005pU-LY
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:40:51 -0400
Received: from fz (e180050190.adsl.alicedsl.de [85.180.50.190])
	by mrelayeu.kundenserver.de (node=mrelayeu0) with ESMTP (Nemesis)
	id 0MKwh2-1KHDAK0f3U-00010Y; Fri, 11 Jul 2008 09:35:40 +0200
Message-ID: <AE1B09919A134F0E9D76869E67654202@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com><D3847051B34641FA9E3E67FBBDEF6C01@fz>
	<ca0f59980807110025m3ad93c8at706dcde24131dd97@mail.gmail.com>
Date: Fri, 11 Jul 2008 09:35:32 +0200
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----=_NextPart_000_001F_01C8E339.76A6C0E0"
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX1+7dnA4qpzRBBZgaGQhNfTPMEeXabwaz5SlUpA
	nmvppmlwtfLsJ3rEEjZk8/DC+YH4XtcRfsxlPdy+Lqomr0/kWX
	fKepabynbJ5Gk4pUa/WIESw6PQ3VfGe
X-detected-kernel: by mx20.gnu.org: Linux 2.6? (barebone, rare!)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] ext4 extent support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 11 Jul 2008 07:41:07 -0000

Dies ist eine mehrteilige Nachricht im MIME-Format.

------=_NextPart_000_001F_01C8E339.76A6C0E0
Content-Type: text/plain;
	format=flowed;
	charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit

From: "Bean" <bean123ch@gmail.com>
Sent: Friday, July 11, 2008 9:25 AM
To: "The development of GRUB 2" <grub-devel@gnu.org>
Subject: Re: [PATCH] ext4 extent support

> Hi,
>
> Can you make a small test image with uninit_bg flag enabled ?
>
> -- 
> Bean

Attached, i made it 30 MB big, because that's the size of the /boot I tested 
with but that shouldn't matter
Thanks for working on it, very nice :) 

------=_NextPart_000_001F_01C8E339.76A6C0E0
Content-Type: application/octet-stream;
	name="ext4.img.bz2"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename="ext4.img.bz2"

QlpoOTFBWSZTWRsgxokAATp/////////////////////////////////////////////4AsfA+J8
AAAAIfee+AAB55sBEASYAATAAAAAAAAABMAAAjB+qAAAAAAAmAACaMIyaMAABMATJgAAAAAAGFFJ
pkGCYmjRgCYTIGg00wBMmE0wJkNGQ00aDTTQ0GB/+qqAmExDRpiMhpphGQxBkNNBkZMRkwJggwAA
mGn/4/VVVDCU0NNADRo0ANDEGRo00AADQ3/6qqZNAD0g9+lU0ANABoGgAGgAMgxDJpoyA0MEZAAG
QDQAABkNABEpU//8VSlQAAAAAAANAAAAAAAAAGgANAANAA0AZAAAAAGQAAaMgAAaAAAAz1Kam00m
AE0xNNGAJ6TJgAEyZMAMhMEBoaMCNMAmI0wmE0xoTAmAgZGDQAIxPUGmAJgAhgBDATBGgiSiJqHp
KeBNqHop5R6mZTBNqZommgPUAPUDT1DTBG03qoYIyPUeTUep7VAeoAep7QaoAMjQGmIxDBNMAmTT
CYhkaAGnqPQmg9QLcbdWbhzPnQu3263mxyg2tjhhlMW42uFknWtrfuZO6XpkMvxbsL8EAL0AEMaN
5maiZiAAGdhyM0syXq0RbxMe0R18VycVDPwFVzEARURyuHk7BREUT4sVFRVRysAAFQzkRBVFQrDQ
pRvZnMJliC3LLiG8ae0uA4ZAwyJhkG/i53L4kmeur4fP0Ggme8RieJ0O7+K3rQ73otHyB5iji8lI
A4AVJ5SUlpianDwTy9QUVJTVEpVSVVWV+WsLPMWlvmrhsur3hYGFiY2QcbjQZSBFmZ2hm5zS1NbY
REEbef0OibB0un1Bjd1et12/sdlwcXJzJA4Ova7bo7dx3N3h5ent8fX7uv8BAkg78F4IKDNIcV6i
BRFohExQ3xRZIIyNiwGh4wjAjQjo8Q+MGzDCxw2QbQNqG2DbhkBkN7Ys+OwxYa6CiiIouvY/1I4+
Pj49oFtttto22222uNEbly5cuVmrKJ1btayqdW41uyt80VaczdU5q3VVVVd9222222zKqtZUarfK
qsyqrKqs4rrbbbbbaqqqqqqqqqqqqqqqqqqqqqqqqqrKqtZVVmVVVVVVVVdl1ttttttVVVVVOu+e
e3je3t7ebdVVVVVVVVVVVVqqqqqqqqqqqqqqqqqqqqqqbdVVlVVVVVVVVVcY1ttttttayqqqqqqq
qqqqqqqpVVVVVVV1iq72ZVVmKqqsrmLKqqtWVVVVVVVVVVVVVVVVVVVVZlVVVVVVVVVVVVVVVVTq
3WVVVVVVVVVVVVVVVVVVVVZlVVVVVVVVVVVVUAAAAAADiq5iqqqqqq4qqq5iqqqq+F1aqnNKrpVd
KqqgDmKrmKrmKrrFVzFVzFVzFXfdWZVOYquYqulUAAAAAAAAAVUAAAAAAAAAAAAAdKoAAAAAAAAA
AAAAqoA6VQAAAAAAAAAAAAAAAAAA4HSqAAAAAAAAAAAAAAAAASqAAAAAAAAAAAAAAAAAAAAAADiq
c70qgAEqgCqgAAAAAAqqquKoAAC7nc7tZrNaVXWs1rWZms1rNaVQAAAssssstG9DfY45EyUSoDZB
MsxFG5EALrBCyCot22hRcsxQNgxBVCyCIioosbjSGic1ZZIp1vsa0rPWN9u+vbXDgmULSna8D55t
t/tA76PCwdTtXb2Ibm9X/pgDAGDBgwYMGBSlKUpSlU1ERERERESyoiIju0aWxpCs2bNntlPFwUpV
nU8ojA0tTXQgAAAAAAADYCjpKWm+tP9vvUVNVV/j81lb+q79/yvsLGys7S1tre4ubq7vL2+v8DB/
uFh4mLFY2PkZOV/svM/+bnZ+ho6Wnqautr7Gztbe5u72/wcPFx8lFy83P0as9R62vsbPs/m1t7m7
vb39/2/8iYghMQQcUGABMKkBacZUC1tVXDihQ/D3fHf/f0/TaC/g6kAHYHZB2gB3T2Qd8Hgs4D/4
PNBtgAAAAAAAAAAAAAAAAAAAAAAAAB3AAAzgJwwzvLHDGudzMzKqqqqqqqqqqqqqqqqqqqqqqqqq
qqqqqqqqqqqqqqqqqqqqqqqqqqqwAAAAAAAAAAAAAAAAAAAAAAAAAAAM4CsMM7yxw8rHkMczG+c5
3Nzcru/P4Y3eZjfobu7u7u7u7u7u7u7u7u7u7u7u7u7u7u7u7u7u7u7u7u7u7u7u7AAAG5gAAAAA
AAAAAAAAAAAAAAAAAAZwH2cfvYzjjnmZjm45uGOWPi+Lj+nOsJmZmZmZnPs+mZmZmZmZmZmZmZmZ
mZmZmZmZmZmZmZmZmZmZmZnY8McNmywxyyw9vlhhmZVhl861pLYJJoVSA1BkQkPLMSoJJdiVBkGR
CT3DErXNDWyaWoMgyDIM3AsyW4a+9XZLLNT0ssyWXZMLrsMcpdifrsUGdgTwAAAAAAAAAAdAAAAA
AAAAAB8/lVVVVVYD3xuwAbrjvIAAaCGsiEgyDIMiEgyDIOkTYNONYGssNnrHCsGRZBkvxKgyeiyR
VQLLChqASDIM1IUNQZDGgVBkGQZrWhqmvNTumBbFnR0hUGT9jEqDIMgad2lyxLYJIMmoCJUGQZBk
zaSDAqkKjAqJIknrmBUPQxqD9kI1AZDjoNRy8Kj8SFRbJUAqqGRZBkGQZB0AVXpGJUGTp8cscPmY
8DjnWbvGGGWOGZlhjllGkee9T6aIiIiIiIiI0n0sREar6iIiIiIiI1WIiNaiI1iIiI9pr2t7DERE
RERERtsRERERERERERERERERERERERERvEREb7EfSj5+GGG95YY5ZDIMl+JUGQZPQRKgGqeLeLbN
WhcpZBkGThwiVNbNWwLIMmVyGks3QViZ6ktgyDIhJiRKzdDUs0jWmYFs8WxK9gqV49iWQ3LA4BgY
TAxGBl4HahVCGq0vXf5LVBNM+0pEYxR+WHo6VftMB0+hpN6Yons4Ch+l38KA0bAzm90AB7cIHNsB
6piK6hiIZxiHkg840HCRPMsURURRffpBZL8pF23ydjRcmLOa/+LuSKcKEgNkGNEg

------=_NextPart_000_001F_01C8E339.76A6C0E0--



