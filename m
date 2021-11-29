Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mrq2D-0004Y9-Br
	for mharc-grub-devel@gnu.org; Mon, 29 Nov 2021 18:26:09 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37178)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shaun.reitan@ndchost.com>)
 id 1mrq2C-0004Y1-9u
 for grub-devel@gnu.org; Mon, 29 Nov 2021 18:26:08 -0500
Received: from jade.ndchost.com ([204.10.36.36]:57394)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shaun.reitan@ndchost.com>)
 id 1mrq29-0003YO-4I
 for grub-devel@gnu.org; Mon, 29 Nov 2021 18:26:08 -0500
Received: from staff.ndchost.com ([204.10.36.76]:57270 helo=[10.1.0.100])
 by jade.ndchost.com with esmtpsa (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.94.2)
 (envelope-from <shaun.reitan@ndchost.com>) id 1mrq1T-0003i8-If
 for grub-devel@gnu.org; Mon, 29 Nov 2021 15:25:22 -0800
From: "Shaun Reitan" <shaun.reitan@ndchost.com>
To: grub-devel@gnu.org
Subject: grub2 + xen + lz4 kernels
Date: Mon, 29 Nov 2021 23:25:22 +0000
Message-Id: <em3db5f780-c842-4b06-9999-dadf523ef054@desktop-19ukaum>
Reply-To: "Shaun Reitan" <shaun.reitan@ndchost.com>
User-Agent: eM_Client/8.2.1659.0
Mime-Version: 1.0
Content-Type: multipart/alternative;
 boundary="------=_MB01061AE3-4BCF-4377-808F-507BA0C2310C"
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
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 29 Nov 2021 23:26:08 -0000

--------=_MB01061AE3-4BCF-4377-808F-507BA0C2310C
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

I currently use XEN to boot PV (paravirt) virtual server instances for=20
our customers. Grub2 introduced support for booting a xen kernel=20
directly from a guests disk image which has worked great for years. We=20
use the following command to build our image

grub-mkstandalone -O x86_64-xen -o grub2-x86_64.gz boot/grub/grub.cfg

What we have been seeing more and more is newer distros like Ubuntu=20
20.04 using lz4 compressed kernel images which will not boot and=20
displays the error "not xen image."

If i use the=20
https://raw.githubusercontent.com/torvalds/linux/master/scripts/extract-vml=
inux=20
utility to decompress the kernel image I am able to boot it without any=20
issues using our current grub2 xen loader.

My question is how can I get lz4 support added into grub2 for xen? We=20
are willing to pay for a dev to add this support if needed as I have=20
limited time to really dig into this.

There are a few workarounds out their, most involve a hook that=20
decompresses the kernel after an update but I'm not wanting to add=20
complexity to the kernel update process. It leaves too much room for=20
error and the possibility of a clients server failing to boot after what=20
should of been a simple kernel upgrade.

Any help, even if just pointing me in the right direction would be=20
appreciated!

--
Shaun Reitan
NDCHost.com

--------=_MB01061AE3-4BCF-4377-808F-507BA0C2310C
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
<body><div>I currently use XEN to boot PV (paravirt) virtual server instanc=
es for our customers. Grub2 introduced support for booting a xen kernel dir=
ectly from a guests disk image which has worked great for years. We use the =
following command to build our image</div><div><br /></div><div><span>grub=
-mkstandalone -O x86_64-xen -o grub2-x86_64.gz boot/grub/grub.cfg</span></d=
iv><div><br /></div><div><span>What we have been seeing more and more is ne=
wer distros like Ubuntu 20.04 using lz4 compressed kernel images which will =
not boot and displays the error "not xen image."</span></div><div><span><b=
r /></span></div><div><span>If i use the=C2=A0</span><a href=3D"https://raw=
.githubusercontent.com/torvalds/linux/master/scripts/extract-vmlinux" style=
=3D"font-size: 12pt;">https://raw.githubusercontent.com/torvalds/linux/mast=
er/scripts/extract-vmlinux</a>=C2=A0utility to decompress the kernel image=
 I am able to boot it without any issues using our current grub2 xen loader.=
</div><div><br /></div><div>My question is how can I get lz4 support added=
 into grub2 for xen? We are willing to pay for a dev to add this support if=
 needed as I have limited time to really dig into this.</div><div><br /></di=
v><div>There are a few workarounds out their, most involve a hook that deco=
mpresses the kernel after an update but I'm not wanting to add complexity t=
o the kernel update process. It leaves too much room for error and the poss=
ibility of a clients server failing to boot after what should of been a sim=
ple kernel upgrade.</div><div><br /></div><div>Any help, even if just point=
ing me in the right direction would be appreciated!</div><div><br /></div><=
div>--</div><div>Shaun Reitan</div><div>NDCHost.com</div><div><br /></div><=
/body></html>
--------=_MB01061AE3-4BCF-4377-808F-507BA0C2310C--


