Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oHVA1-0002H5-6J
	for mharc-grub-devel@gnu.org; Fri, 29 Jul 2022 14:56:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37052)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oHV9u-0002Gt-VN
 for grub-devel@gnu.org; Fri, 29 Jul 2022 14:56:26 -0400
Received: from msg-1.mailo.com ([213.182.54.11]:36622)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oHV9s-0001VN-Rq
 for grub-devel@gnu.org; Fri, 29 Jul 2022 14:56:26 -0400
Received: by www.mailo.com with http webmail; Fri, 29 Jul 2022
 20:56:18 +0200 (CEST)
X-EA-Auth: BvJTdnFUnnA8HZTAfFq6JxlDmawKQx4yeRrGpeN+PT1esw9SKBaIWMVBWXdTgQvAvX+YaXwL6N9eROxH6OqOWcI21s9hXuHC
From: brutser@perso.be
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
 development@efficientek.com,
 ps@pks.im
Date: Fri, 29 Jul 2022 20:56:18 +0200 (CEST)
Subject: [PATCH v3 0/3] Cryptomount detached headers
X-Priority: 3
MIME-Version: 1.0
X-Mailer: COMS/EA22.05/r20220615
Message-ID: <ea-mime-62e42d52-3d39-40e2decc@www.mailo.com>
Content-Type: multipart/alternative;
 boundary="----=_NextPart_001_62e42d52_3d39_4067612e"
Received-SPF: pass client-ip=213.182.54.11; envelope-from=brutser@perso.be;
 helo=msg-1.mailo.com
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
X-List-Received-Date: Fri, 29 Jul 2022 18:56:27 -0000

------=_NextPart_001_62e42d52_3d39_4067612e
Content-Type: text/plain;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable


testing detached header failed:



1. built grub payload with following modules: ahci usb_keyboard part_msdos=
 part_gpt at_keyboard cbfs cryptodisk luks2 lvm gcry_rijndael gcry_sha1 gcr=
y_sha256 gcry_sha512

2. encrypt a partition: cryptsetup luksFormat --type luks2 -q -h sha512 -s=
 512 --pbkdf pbkdf2 --header /path/to/header --luks2-metadata-size=3D16k --=
luks2-keyslots-size=3D512k /dev/sda1

(where --luks2-metadata-size=3D16k --luks2-keyslots-size=3D512k is optiona=
l, this is just to minimize header size, but I also tested without).

3. from the grub cmd, i try to decrypt this partition using: cryptomount -=
H /path/to/header (ahci0,msdos1)



4. I also tried luks1 encryption with detached header.



whatever I try, I always get the same error:

"no cryptodisk module can handle this device"



Is this feature not 100% implemented yet, I saw people already verifying t=
he patches and would expect this to be working, so if yes, this seems like =
a bug.




------=_NextPart_001_62e42d52_3d39_4067612e
Content-Type: text/html;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><div>testing detached header failed:</div><div><br></div><div>1. built =
grub payload with following modules: ahci=20
usb_keyboard part_msdos part_gpt at_keyboard cbfs cryptodisk luks2 lvm=20
gcry_rijndael gcry_sha1 gcry_sha256 gcry_sha512</div><div>2. encrypt a par=
tition: cryptsetup
 luksFormat --type luks2 -q -h sha512 -s 512 --pbkdf pbkdf2 --header=20
/path/to/header --luks2-metadata-size=3D16k --luks2-keyslots-size=3D512k=
=20
/dev/sda1</div><div>(where --luks2-metadata-size=3D16k --luks2-keyslots-si=
ze=3D512k is optional, this is just to minimize header size, but I also tes=
ted without).</div><div>3. from the grub cmd, i try to decrypt this partiti=
on using: cryptomount -H /path/to/header (ahci0,msdos1)</div><div><br></div=
><div>4. I also tried luks1 encryption with detached header.</div><div><br>=
</div><div>whatever I try, I always get the same error:</div><div><div><b>&=
quot;no cryptodisk module can handle this device&quot;</b></div><div><b><br=
></b></div><div>Is this feature not 100% implemented yet, I saw people alre=
ady verifying the patches and would expect this to be working, so if yes, t=
his seems like a bug.<br></div></div>

------=_NextPart_001_62e42d52_3d39_4067612e--



