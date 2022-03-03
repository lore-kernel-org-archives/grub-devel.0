Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nPsYO-0005pK-Iz
	for mharc-grub-devel@gnu.org; Thu, 03 Mar 2022 16:00:04 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58910)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shaun.reitan@ndchost.com>)
 id 1nPsYM-0005ji-Fu
 for grub-devel@gnu.org; Thu, 03 Mar 2022 16:00:02 -0500
Received: from jade.ndchost.com ([204.10.36.36]:57098)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shaun.reitan@ndchost.com>)
 id 1nPsYK-0003wJ-Ew
 for grub-devel@gnu.org; Thu, 03 Mar 2022 16:00:02 -0500
Received: from staff.ndchost.com ([204.10.36.76]:53896 helo=[10.1.0.100])
 by jade.ndchost.com with esmtpsa (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.94.2)
 (envelope-from <shaun.reitan@ndchost.com>) id 1nPsXf-0008FK-10
 for grub-devel@gnu.org; Thu, 03 Mar 2022 12:59:17 -0800
From: "Shaun Reitan" <shaun.reitan@ndchost.com>
To: grub-devel@gnu.org
Subject: Load grub from grub (XEN-PVH)
Date: Thu, 03 Mar 2022 20:59:17 +0000
Message-Id: <em0e3c77cb-ae37-4824-98a8-203662721183@desktop-19ukaum>
Reply-To: "Shaun Reitan" <shaun.reitan@ndchost.com>
User-Agent: eM_Client/8.2.1659.0
Mime-Version: 1.0
Content-Type: multipart/alternative;
 boundary="------=_MB4467AB78-4F39-48BB-A953-5ED4453D8D01"
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - jade.ndchost.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - ndchost.com
X-Get-Message-Sender-Via: jade.ndchost.com: authenticated_id:
 shaun.reitan@ndchost.com
X-Authenticated-Sender: jade.ndchost.com: shaun.reitan@ndchost.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
Received-SPF: pass client-ip=204.10.36.36;
 envelope-from=shaun.reitan@ndchost.com; helo=jade.ndchost.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 03 Mar 2022 21:00:03 -0000

--------=_MB4467AB78-4F39-48BB-A953-5ED4453D8D01
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

I run a Xen virtual environment of with PVH guests.

I've built a grub2 image that loads the grub config from the guests disk=20
so that grub can boot the correct kernel from that guests disk.

This works great with distro's that use unmodified versions of grub2 but=20
if I try to use a distro like CentOS 8 I run into problems because they=20
look to have patched in something called blscfg and what ends up=20
happening is I get the error /boot/grub/i386-xen_pvh/blscfg.mod not=20
found.

I'm curious if there is a way to build a grub2 PVH image that would load=20
grub2, it's config and modules from the disk?

--
Shaun R
--------=_MB4467AB78-4F39-48BB-A953-5ED4453D8D01
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head>

<style id=3D"css_styles">=20
blockquote.cite { margin-left: 5px; margin-right: 0px; padding-left: 10px;=
 padding-right:0px; border-left: 1px solid #cccccc }
blockquote.cite2 {margin-left: 5px; margin-right: 0px; padding-left: 10px;=
 padding-right:0px; border-left: 1px solid #cccccc; margin-top: 3px; padding=
-top: 0px; }
a img { border: 0px; }
li[style=3D'text-align: center;'], li[style=3D'text-align: center; '], li[s=
tyle=3D'text-align: right;'], li[style=3D'text-align: right; '] {  list-sty=
le-position: inside;}
body { font-family: Segoe UI; font-size: 12pt;   }=20
.quote { margin-left: 1em; margin-right: 1em; border-left: 5px #ebebeb soli=
d; padding-left: 0.3em; }
 </style>
</head>
<body>I run a Xen virtual environment of with PVH guests.<div><br /></div><=
div>I've built a grub2 image that loads the grub config from the guests dis=
k so that grub can boot the correct kernel from that guests disk.</div><div=
><span><br /></span></div><div><span>This works great with distro's that us=
e unmodified versions of grub2 but if I try to use a distro like CentOS 8 I =
run into problems because they look to have patched in something called bl=
scfg and what ends up happening is I get the error /boot/grub/i386-xen_pvh/=
blscfg.mod not found.</span></div><div><br /></div><div>I'm curious if ther=
e is a way to build a grub2 PVH image that would load grub2, it's config an=
d modules from the disk?</div><div><br /></div><div>--</div><div>Shaun R</d=
iv></body></html>
--------=_MB4467AB78-4F39-48BB-A953-5ED4453D8D01--


