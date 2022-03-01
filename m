Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nP36T-0007Zk-KX
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2022 09:03:49 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35468)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chkimes@github.com>)
 id 1nP36N-0007SC-Fw
 for grub-devel@gnu.org; Tue, 01 Mar 2022 09:03:47 -0500
Received: from [2a00:1450:4864:20::22f] (port=39803
 helo=mail-lj1-x22f.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chkimes@github.com>)
 id 1nP36K-0003Xj-JW
 for grub-devel@gnu.org; Tue, 01 Mar 2022 09:03:42 -0500
Received: by mail-lj1-x22f.google.com with SMTP id bn33so22023905ljb.6
 for <grub-devel@gnu.org>; Tue, 01 Mar 2022 06:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=github.com; s=google;
 h=mime-version:from:date:message-id:subject:to;
 bh=90HMj4pbhwb+0W0wJsKrM7nrh/p3bFmpqGRixfD7Wps=;
 b=EjptvdlGLP5eAGFOvZx2T1ZLimTWDGiTpRvn918DxRkDBl5L8fbRSqspSWEbZuN7Zl
 RTDq9oMvpnIPySiYj12vB0fKUeEA2eyH0XkM+FmJlU8pwW9L+/PniKL6aKEVhjpv/XTw
 bQfuroW5FuncMXm+G1T5fwqfcrnfoB28UD3rADSOqB7We3c2gE+ZSam46Ga7+hcCLlOx
 tE3hDeawdCcdECNAxCWBs9v99l3wStB5sOGmOcS9l4ExT/eUmBVnyFmVjXaKZWlCwIhb
 eqvmFrAZkrBUEuh05TfPSXuJMvZBit6pDsXt2jTTpPuNRq1Do56g0ft2p1eLcDGn3SmF
 h8qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=90HMj4pbhwb+0W0wJsKrM7nrh/p3bFmpqGRixfD7Wps=;
 b=W+hSeEPYypzMI10SdWy0Zhge4y6/ZEgCWtdPxNCzbwUwPAaKjTqXUCkY32/ueQNrGP
 kGiGwxZ4qeKndKhWBNzFk0Vl9bXV2YMsJyqI1xvoPeTZtSLXNlicWfBNaBUDdYymCZNH
 32wAbfJsQIB/rct04L0Es3LuBgyYCZ7/RUyyIeW3YSkZeynVo9LlUn7w8qaShuHc8klx
 bWmo9bUpO5d05yqkKDFOnZVxlh0zrReAS1couZJq7LvWJwi9jo2A+nQO/Cp/cKPCuO7F
 Acdcs+lUnRNNOyw+EAkdQRpLbhWLyvQFR5x4474acu2g5HaQttV3J9XidtcQG+Z0sdVb
 wNsw==
X-Gm-Message-State: AOAM530G9cE0hGZIwu5zGmPdBqNmSzz+Jj3yaCL2CmJD6qYOfRyzlQ9g
 1qAzP9JEQSI+PTsou4zP7hes6RxruYq5EyBRv2bYrvbg7+DysA==
X-Google-Smtp-Source: ABdhPJzWNIrKq6VAVicu0pqbWFcW7YAUXbTRbls7s91/RbqCnDM7mpevtOEQJl8T3i9PVPqDAyrGl0pyBkd9aXjjTwY=
X-Received: by 2002:a2e:b954:0:b0:239:2768:cf0b with SMTP id
 20-20020a2eb954000000b002392768cf0bmr16936510ljs.245.1646143417804; Tue, 01
 Mar 2022 06:03:37 -0800 (PST)
MIME-Version: 1.0
From: Chad Kimes <chkimes@github.com>
Date: Tue, 1 Mar 2022 09:03:27 -0500
Message-ID: <CABTKjswBLKBRNJuM87rSikQSLpoc5PpYrkH4jGmaOsuB+LVP2w@mail.gmail.com>
Subject: [PATCH] Fix vlan networking on little-endian systems
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000ab6e3305d928a13b"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::22f
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=chkimes@github.com; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 01 Mar 2022 14:03:47 -0000

--000000000000ab6e3305d928a13b
Content-Type: text/plain; charset="UTF-8"

The interface vlantag appears to have never worked on little-endian
systems. This small initial patch is mostly to get my feet wet in the GRUB
dev process. Once this is accepted, I intend to submit a few more patches
that (a) allow vlan configuration via a command from the net module and (b)
auto-configure vlan from the UEFI device used for PXE booting.


diff --git a/grub-core/net/ethernet.c b/grub-core/net/ethernet.c
index 4d7ceed6f..e49ccc940 100644
--- a/grub-core/net/ethernet.c
+++ b/grub-core/net/ethernet.c
@@ -58,7 +58,7 @@ send_ethernet_packet (struct
grub_net_network_level_interface *inf,
   struct etherhdr *eth;
   grub_err_t err;
   grub_uint8_t etherhdr_size;
-  grub_uint16_t vlantag_id = VLANTAG_IDENTIFIER;
+  grub_uint16_t vlantag_id = grub_cpu_to_be16 (VLANTAG_IDENTIFIER);

   etherhdr_size = sizeof (*eth);
   COMPILE_TIME_ASSERT (sizeof (*eth) + 4 < GRUB_NET_MAX_LINK_HEADER_SIZE);
@@ -93,8 +93,9 @@ send_ethernet_packet (struct
grub_net_network_level_interface *inf,
                    (char *) nb->data + etherhdr_size - 6, 2);

       /* Add the tag in the middle */
+      grub_uint16_t vlantag = grub_cpu_to_be16 (inf->vlantag);
       grub_memcpy ((char *) nb->data + etherhdr_size - 6, &vlantag_id, 2);
-      grub_memcpy ((char *) nb->data + etherhdr_size - 4, (char *)
&(inf->vlantag), 2);
+      grub_memcpy ((char *) nb->data + etherhdr_size - 4, &vlantag, 2);
     }

   return inf->card->driver->send (inf->card, nb);
@@ -118,9 +119,9 @@ grub_net_recv_ethernet_packet (struct grub_net_buff *nb,
   /* Check if a vlan-tag is present. If so, the ethernet header is 4 bytes
*/
   /* longer than the original one. The vlantag id is extracted and the
header */
   /* is reseted to the original size. */
-  if (grub_get_unaligned16 (nb->data + etherhdr_size - 2) ==
VLANTAG_IDENTIFIER)
+  if (grub_get_unaligned16 (nb->data + etherhdr_size - 2) ==
grub_cpu_to_be16 (VLANTAG_IDENTIFIER))
     {
-      vlantag = grub_get_unaligned16 (nb->data + etherhdr_size);
+      vlantag = grub_be_to_cpu16 (grub_get_unaligned16 (nb->data +
etherhdr_size));
       etherhdr_size += 4;
       /* Move eth type to the original position */
       grub_memcpy((char *) nb->data + etherhdr_size - 6,

--000000000000ab6e3305d928a13b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">The interface vlantag=C2=A0appears to have never worked on=
 little-endian systems. This small initial patch is mostly to get my feet w=
et in the GRUB dev process. Once this is accepted, I intend to submit a few=
 more patches that (a) allow vlan configuration via a command from the net =
module and (b) auto-configure vlan from the UEFI device used for PXE bootin=
g.<div><br></div><div><br></div><div>diff --git a/grub-core/net/ethernet.c =
b/grub-core/net/ethernet.c<br>index 4d7ceed6f..e49ccc940 100644<br>--- a/gr=
ub-core/net/ethernet.c<br>+++ b/grub-core/net/ethernet.c<br>@@ -58,7 +58,7 =
@@ send_ethernet_packet (struct grub_net_network_level_interface *inf,<br>=
=C2=A0 =C2=A0struct etherhdr *eth;<br>=C2=A0 =C2=A0grub_err_t err;<br>=C2=
=A0 =C2=A0grub_uint8_t etherhdr_size;<br>- =C2=A0grub_uint16_t vlantag_id =
=3D VLANTAG_IDENTIFIER;<br>+ =C2=A0grub_uint16_t vlantag_id =3D grub_cpu_to=
_be16 (VLANTAG_IDENTIFIER);<br><br>=C2=A0 =C2=A0etherhdr_size =3D sizeof (*=
eth);<br>=C2=A0 =C2=A0COMPILE_TIME_ASSERT (sizeof (*eth) + 4 &lt; GRUB_NET_=
MAX_LINK_HEADER_SIZE);<br>@@ -93,8 +93,9 @@ send_ethernet_packet (struct gr=
ub_net_network_level_interface *inf,<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (char *) nb-&gt;data + etherhdr_size - 6=
, 2);<br><br>=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Add the tag in the middle */<br>=
+ =C2=A0 =C2=A0 =C2=A0grub_uint16_t vlantag =3D grub_cpu_to_be16 (inf-&gt;v=
lantag);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memcpy ((char *) nb-&gt;data + =
etherhdr_size - 6, &amp;vlantag_id, 2);<br>- =C2=A0 =C2=A0 =C2=A0grub_memcp=
y ((char *) nb-&gt;data + etherhdr_size - 4, (char *) &amp;(inf-&gt;vlantag=
), 2);<br>+ =C2=A0 =C2=A0 =C2=A0grub_memcpy ((char *) nb-&gt;data + etherhd=
r_size - 4, &amp;vlantag, 2);<br>=C2=A0 =C2=A0 =C2=A0}<br><br>=C2=A0 =C2=A0=
return inf-&gt;card-&gt;driver-&gt;send (inf-&gt;card, nb);<br>@@ -118,9 +1=
19,9 @@ grub_net_recv_ethernet_packet (struct grub_net_buff *nb,<br>=C2=A0 =
=C2=A0/* Check if a vlan-tag is present. If so, the ethernet header is 4 by=
tes */<br>=C2=A0 =C2=A0/* longer than the original one. The vlantag id is e=
xtracted and the header */<br>=C2=A0 =C2=A0/* is reseted to the original si=
ze. */<br>- =C2=A0if (grub_get_unaligned16 (nb-&gt;data + etherhdr_size - 2=
) =3D=3D VLANTAG_IDENTIFIER)<br>+ =C2=A0if (grub_get_unaligned16 (nb-&gt;da=
ta + etherhdr_size - 2) =3D=3D grub_cpu_to_be16 (VLANTAG_IDENTIFIER))<br>=
=C2=A0 =C2=A0 =C2=A0{<br>- =C2=A0 =C2=A0 =C2=A0vlantag =3D grub_get_unalign=
ed16 (nb-&gt;data + etherhdr_size);<br>+ =C2=A0 =C2=A0 =C2=A0vlantag =3D gr=
ub_be_to_cpu16 (grub_get_unaligned16 (nb-&gt;data + etherhdr_size));<br>=C2=
=A0 =C2=A0 =C2=A0 =C2=A0etherhdr_size +=3D 4;<br>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0/* Move eth type to the original position */<br>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_memcpy((char *) nb-&gt;data + etherhdr_size - 6,<br></div></div>

--000000000000ab6e3305d928a13b--

