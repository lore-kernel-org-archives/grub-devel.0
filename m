Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dUGcN-0002yW-Qo
	for mharc-grub-devel@gnu.org; Sun, 09 Jul 2017 14:07:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33328)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hschweizer@gmx.net>) id 1dUE9Q-0005sz-UV
	for grub-devel@gnu.org; Sun, 09 Jul 2017 11:29:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hschweizer@gmx.net>) id 1dUE9M-0001xj-0i
	for grub-devel@gnu.org; Sun, 09 Jul 2017 11:29:36 -0400
Received: from mout.gmx.net ([212.227.15.19]:53947)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <hschweizer@gmx.net>) id 1dUE9L-0001wb-Kl
	for grub-devel@gnu.org; Sun, 09 Jul 2017 11:29:31 -0400
Received: from mail-pg0-f50.google.com ([74.125.83.50]) by mail.gmx.com
	(mrgmx003 [212.227.17.190]) with ESMTPSA (Nemesis) id
	0LoEPJ-1eARaD1YL3-00gDME for <grub-devel@gnu.org>;
	Sun, 09 Jul 2017 17:29:28 +0200
Received: by mail-pg0-f50.google.com with SMTP id t186so37793538pgb.1
	for <grub-devel@gnu.org>; Sun, 09 Jul 2017 08:29:27 -0700 (PDT)
X-Gm-Message-State: AIVw113J3h3ChdbiRvO/+v4ytIFkUNNKO/ZS8YiuSkiQgpSFNFrwBFTM
	qe5Eed98TW3uq/KvCJUJG3XPfhhDBA==
X-Received: by 10.98.107.133 with SMTP id g127mr40389560pfc.202.1499614166670; 
	Sun, 09 Jul 2017 08:29:26 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.100.181.81 with HTTP; Sun, 9 Jul 2017 08:29:26 -0700 (PDT)
From: Hannes Schweizer <hschweizer@gmx.net>
Date: Sun, 9 Jul 2017 17:29:26 +0200
X-Gmail-Original-Message-ID: <CAOfGOYyxP-DFP=R7siCqc69fE0c4+UuSD2x5P0pwA-iP3+_LUA@mail.gmail.com>
Message-ID: <CAOfGOYyxP-DFP=R7siCqc69fE0c4+UuSD2x5P0pwA-iP3+_LUA@mail.gmail.com>
Subject: [PATCH] workaround for multi-device probing in grub-mkconfig
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="001a113d8174b464f30553e421f9"
X-Provags-ID: V03:K0:mdI5Owe/M6wB8g5YnWN8uRCI1HezpxBif4Wijqic133XT5lWXt2
	hk7IImO8okGaNeWtaRtIaAE5jm4C0mL8JaAvgXDxQrPnS7rO0i5X0Lm2MJhSd8wWgDOtQHm
	PGzwRTqqvoJ8VpgfBIZRmHkknm0iK2NlRSJCUPJSBeay4w1ycLJOMXgRvSH4610NjUWdwcq
	CE/Yy+17H875qiMOSYFeg==
X-UI-Out-Filterresults: notjunk:1;V01:K0:M0aXd8p0D8o=:m1pFvdAErifZBa0FwSp2dM
	iRYrcDmfRR/vwsQrHJLoCKY7wMxMhjsgF1+QlHbiZdq9jsaF6X+MBzQc+k+KLtFShHu3LIGm2
	QmMpx4ykYbX1iXTf0Hhc1smAL/0m00+q1HhhQGD+yqeeKlUEv3OFrD4Y25eGeHoZvnzPwh8s7
	E3yJMmjbxFcsbdG/Xi382rmuyEtkSruJMiwHXiLTib679VEY/ojbEilqGWCyBgGqvSeY0wqsy
	nHxfArLkKJ091nRw9oOYBr/ZVQJHA9ExFyKg3Bfffulca4lmn49Qb6td4Eoc3Bgn+oHLa1sWV
	7J6IEFvoYRr71Dcknkt5TUqxxubLFlHewdfrQvnAhyqfZDBI+c1xXc4qQgGrCNXia6NNSskq+
	IQSqeirT6PoOcDWlnugHQ6/HIPYHVlAVwuWh2/Hc4rv+CZ6bRURPkcbqU8cnqK/xCeRcJ+I+E
	63zXjye85wnHRYtpkf6emI1j28BJdw0UgmybhVQP+0sJXlGyJf7rQlP2zYlrgimdZYX4vrh8A
	C7jrXNaKhwkbzU57a8AjCn04eI4x5Yz6qMAwMGG4SXzo1nayaOOQ/qm9z/RaLXQBfkoBVfJgP
	btncseAshm0sEvqNhBOViX1s2p8+cViSXPO47yzTuVMdQ9beXioK4xJb7bJ8/nEnoKJJc3R+C
	OFg4xx5z62jsG6S9wHr6CeQdp0BH3rG/tyyjQplQTFxJP8+1om46NkqdRJ8XTx+nKbL2bCWdz
	D1jnGcSqNsxFaSRXUzCTkMHpTjk3Pn77gRMOwrZepz0aUyq3Z70AzoFO5Fyx7xAebt5SP5Otv
	GQj9UkY
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 212.227.15.19
X-Mailman-Approved-At: Sun, 09 Jul 2017 14:07:39 -0400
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
X-List-Received-Date: Sun, 09 Jul 2017 15:29:38 -0000

--001a113d8174b464f30553e421f9
Content-Type: text/plain; charset="UTF-8"

upstream bug: https://savannah.gnu.org/bugs/?48228
Gentoo bug: https://bugs.gentoo.org/show_bug.cgi?id=581904
---
 util/grub-mkconfig.in | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index f8496d28b..c4544460c 100644
--- a/util/grub-mkconfig.in
+++ b/util/grub-mkconfig.in
@@ -132,16 +132,16 @@ else
 fi

 # Device containing our userland.  Typically used for root= parameter.
-GRUB_DEVICE="`${grub_probe} --target=device /`"
-GRUB_DEVICE_UUID="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_uuid
2> /dev/null`" || true
+GRUB_DEVICE="`${grub_probe} --target=device / | sort | head -n1`"
+GRUB_DEVICE_UUID="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_uuid
2> /dev/null` | sort | head -n1" || true

 # Device containing our /boot partition.  Usually the same as GRUB_DEVICE.
-GRUB_DEVICE_BOOT="`${grub_probe} --target=device /boot`"
-GRUB_DEVICE_BOOT_UUID="`${grub_probe} --device ${GRUB_DEVICE_BOOT}
--target=fs_uuid 2> /dev/null`" || true
+GRUB_DEVICE_BOOT="`${grub_probe} --target=device /boot | sort | head -n1`"
+GRUB_DEVICE_BOOT_UUID="`${grub_probe} --device ${GRUB_DEVICE_BOOT}
--target=fs_uuid 2> /dev/null` | sort | head -n1" || true

 # Filesystem for the device containing our userland.  Used for stuff like
 # choosing Hurd filesystem module.
-GRUB_FS="`${grub_probe} --device ${GRUB_DEVICE} --target=fs 2> /dev/null
|| echo unknown`"
+GRUB_FS="`${grub_probe} --device ${GRUB_DEVICE} --target=fs 2> /dev/null
|| echo unknown | sort | head -n1`"

 if [ x"$GRUB_FS" = xunknown ]; then
     GRUB_FS="$(stat -f --printf=%T / || echo unknown)"
--
2.13.0

--001a113d8174b464f30553e421f9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br>upstream bug: <a href=3D"https://savannah.gnu.org/bugs=
/?48228">https://savannah.gnu.org/bugs/?48228</a><br>Gentoo bug: <a href=3D=
"https://bugs.gentoo.org/show_bug.cgi?id=3D581904">https://bugs.gentoo.org/=
show_bug.cgi?id=3D581904</a><br>---<br>=C2=A0util/<a href=3D"http://grub-mk=
config.in">grub-mkconfig.in</a> | 10 +++++-----<br>=C2=A01 file changed, 5 =
insertions(+), 5 deletions(-)<br><br>diff --git a/util/<a href=3D"http://gr=
ub-mkconfig.in">grub-mkconfig.in</a> b/util/<a href=3D"http://grub-mkconfig=
.in">grub-mkconfig.in</a><br>index f8496d28b..c4544460c 100644<br>--- a/uti=
l/<a href=3D"http://grub-mkconfig.in">grub-mkconfig.in</a><br>+++ b/util/<a=
 href=3D"http://grub-mkconfig.in">grub-mkconfig.in</a><br>@@ -132,16 +132,1=
6 @@ else<br>=C2=A0fi<br><br>=C2=A0# Device containing our userland.=C2=A0 =
Typically used for root=3D parameter.<br>-GRUB_DEVICE=3D&quot;`${grub_probe=
} --target=3Ddevice /`&quot;<br>-GRUB_DEVICE_UUID=3D&quot;`${grub_probe} --=
device ${GRUB_DEVICE} --target=3Dfs_uuid 2&gt; /dev/null`&quot; || true<br>=
+GRUB_DEVICE=3D&quot;`${grub_probe} --target=3Ddevice / | sort | head -n1`&=
quot;<br>+GRUB_DEVICE_UUID=3D&quot;`${grub_probe} --device ${GRUB_DEVICE} -=
-target=3Dfs_uuid 2&gt; /dev/null` | sort | head -n1&quot; || true<br><br>=
=C2=A0# Device containing our /boot partition.=C2=A0 Usually the same as GR=
UB_DEVICE.<br>-GRUB_DEVICE_BOOT=3D&quot;`${grub_probe} --target=3Ddevice /b=
oot`&quot;<br>-GRUB_DEVICE_BOOT_UUID=3D&quot;`${grub_probe} --device ${GRUB=
_DEVICE_BOOT} --target=3Dfs_uuid 2&gt; /dev/null`&quot; || true<br>+GRUB_DE=
VICE_BOOT=3D&quot;`${grub_probe} --target=3Ddevice /boot | sort | head -n1`=
&quot;<br>+GRUB_DEVICE_BOOT_UUID=3D&quot;`${grub_probe} --device ${GRUB_DEV=
ICE_BOOT} --target=3Dfs_uuid 2&gt; /dev/null` | sort | head -n1&quot; || tr=
ue<br><br>=C2=A0# Filesystem for the device containing our userland.=C2=A0 =
Used for stuff like<br>=C2=A0# choosing Hurd filesystem module.<br>-GRUB_FS=
=3D&quot;`${grub_probe} --device ${GRUB_DEVICE} --target=3Dfs 2&gt; /dev/nu=
ll || echo unknown`&quot;<br>+GRUB_FS=3D&quot;`${grub_probe} --device ${GRU=
B_DEVICE} --target=3Dfs 2&gt; /dev/null || echo unknown | sort | head -n1`&=
quot;<br><br>=C2=A0if [ x&quot;$GRUB_FS&quot; =3D xunknown ]; then<br>=C2=
=A0=C2=A0=C2=A0=C2=A0 GRUB_FS=3D&quot;$(stat -f --printf=3D%T / || echo unk=
nown)&quot;<br>--<br>2.13.0<br><br></div>

--001a113d8174b464f30553e421f9--

