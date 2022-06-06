Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nyGUe-0000GX-RF
	for mharc-grub-devel@gnu.org; Mon, 06 Jun 2022 13:26:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35796)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nyGUd-0000E3-3c
 for grub-devel@gnu.org; Mon, 06 Jun 2022 13:26:19 -0400
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b]:41873)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nyGUb-0003lB-0V
 for grub-devel@gnu.org; Mon, 06 Jun 2022 13:26:18 -0400
Received: by mail-ej1-x62b.google.com with SMTP id u12so30300045eja.8
 for <grub-devel@gnu.org>; Mon, 06 Jun 2022 10:26:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=LOnqcnog3JaBPXckCGRke/6QrvIls7eiRMNJPMSyj4c=;
 b=omdyWUtB7O35aTLB7z+E1lDeTLBAi7RxCWiM2FHztfnjuxhsxqwK0rTXDkcWmkD3um
 ZzJahVK5zieWYClo3zb9vDGCWgMr4slTrr8xvME/TMHv4NhtCebbl672jPv3d2fkVUzR
 gt/4hoQHFVT66FirV/AQBS+Ci8YMf1SWxEd+n1K6Lce5SUCQLDljPb85OvPZ54Bk2gnk
 bSTyC/DzWZnTxkArMKWY6/TTf0h5YMe71qXz6HBnTOwKEpD0XEG9Y2pNJ5bsdX6gNWuf
 al2XSK3YsvX2zWOsqUIoJ7zXyiQkP39xMIESP+t2CKdQfPO/8ddHsG0J5fmX1Luuhrph
 Kp1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=LOnqcnog3JaBPXckCGRke/6QrvIls7eiRMNJPMSyj4c=;
 b=Xc0R5aVnf4vgbFpStoczUVb2KI5LMH47UHihFCMbB5r12Q23CbGOOU1STexkhWuslz
 6lBjEQxYUST5IzN4jT6pwQ2l+YXW4mT/m/aCDWSNfmAyqVgMoSymHVdj+ZpaX4sB23iN
 WrzNvq3aDqrfABFEQFAzCSAXM9omkovg+xDgSj2PSDmZXZ8gp1Mu7ZYkivDq6P+akfUy
 yUt3I6NrGaLacCipcXJnRCyQn58ucJ6R6TV1zQpPbYIttpnWuFhHtXf2Akdqh8tupuV2
 KqKdAR2qNjDXPjFrEfzsCmCcVUl/roLqlZF9OHEUEAW4qDo2kfqBx6qsPKLjSsFnqxN9
 +2kA==
X-Gm-Message-State: AOAM530jRjV60aMWt8ZPk0WmNw27gQWohs3Hr4LjyhBohEdIzThJq5qZ
 bvsvem1SubhXQblD9rTIefRPX0Nwxff0nY+M3HKnF2Eu
X-Google-Smtp-Source: ABdhPJyTYDzpTORgp4wx9uZWaHaqYHl51+kXT0hhGhjCRBsE1ezB899adKgRZjk4A0nttU/eRmHb4i1kBMgib/SZ3Jc=
X-Received: by 2002:a17:907:7f8d:b0:711:d8db:2714 with SMTP id
 qk13-20020a1709077f8d00b00711d8db2714mr2635745ejc.63.1654536374271; Mon, 06
 Jun 2022 10:26:14 -0700 (PDT)
MIME-Version: 1.0
References: <20220606163656.1044299-1-robert@leblancnet.us>
 <CAEaD8JNQ6W5VQXOLLzg+OxyO-dLz4digs3nSQLoO1jjDUGY-KQ@mail.gmail.com>
In-Reply-To: <CAEaD8JNQ6W5VQXOLLzg+OxyO-dLz4digs3nSQLoO1jjDUGY-KQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 6 Jun 2022 19:26:02 +0200
Message-ID: <CAEaD8JPNh9Kvmz-zdKGbBOCPMOHg3FaSoWQ4K7cF58mD8+UUvw@mail.gmail.com>
Subject: Re: [PATCH] Add some randomness to TCP source port selection.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000db442d05e0cac472"
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 06 Jun 2022 17:26:19 -0000

--000000000000db442d05e0cac472
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 6 juin 2022, 19:25, Vladimir 'phcoder' Serbinenko <phcoder@gmail.co=
m>
a =C3=A9crit :

> 256 is a bad modulo. A prime would be a much better one for those
> purposes. Also get_time_ms counts up from arbitrary point in time, often
> boot. I suggest using some combination of etc
>
RTC, not etc

>
>  and get_time to seed an LFSR algorithm
>
> Le lun. 6 juin 2022, 18:37, Robert LeBlanc <robert@leblancnet.us> a
> =C3=A9crit :
>
>> GRUB uses a static source TCP port and increments for each new
>> connection. When rapidly restarting GRUB this can cause issues with some
>> firewalls that suspect that a reply attack is happening. In addition
>> GRUB does not ACK the last FIN,ACK when booting the kernel and initrd
>> from HTTP for example. This cause the remote HTTP server to keep the TCP
>> session in TIME_WAIT and reject new connections from the same port
>> combination when restarted quickly. This helps to work around both
>> problems by shifting the source port by a small amount based on time.
>>
>> The missing final ACK should also be addressed, but I'm not sure how to
>> resolve that.
>>
>> Signed-off-by: Robert LeBlanc <robert@leblancnet.us>
>> ---
>>  grub-core/net/tcp.c | 4 ++--
>>  1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/grub-core/net/tcp.c b/grub-core/net/tcp.c
>> index 93dee0caa..2eefd3168 100644
>> --- a/grub-core/net/tcp.c
>> +++ b/grub-core/net/tcp.c
>> @@ -569,7 +569,7 @@ grub_net_tcp_open (char *server,
>>    struct grub_net_network_level_interface *inf;
>>    grub_net_network_level_address_t gateway;
>>    grub_net_tcp_socket_t socket;
>> -  static grub_uint16_t in_port =3D 21550;
>> +  grub_uint16_t in_port =3D 21550 + grub_get_time_ms () % 256;
>>    struct grub_net_buff *nb;
>>    struct tcphdr *tcph;
>>    int i;
>> @@ -603,7 +603,7 @@ grub_net_tcp_open (char *server,
>>    socket->inf =3D inf;
>>    socket->out_nla =3D addr;
>>    socket->ll_target_addr =3D ll_target_addr;
>> -  socket->in_port =3D in_port++;
>> +  socket->in_port =3D in_port;
>>    socket->recv_hook =3D recv_hook;
>>    socket->error_hook =3D error_hook;
>>    socket->fin_hook =3D fin_hook;
>> --
>> 2.35.1
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--000000000000db442d05e0cac472
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 6 juin 2022, 19:25, Vladimir &#39;phcoder&#39;=
 Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&=
gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D=
"auto">256 is a bad modulo. A prime would be a much better one for those pu=
rposes. Also get_time_ms counts up from arbitrary point in time, often boot=
. I suggest using some combination of etc</div><div dir=3D"auto"></div></bl=
ockquote></div></div><div>RTC, not etc</div><div><div class=3D"gmail_quote"=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex"><div dir=3D"auto"><br></div><div dir=3D"aut=
o">=C2=A0and get_time to seed an LFSR algorithm</div><br><div class=3D"gmai=
l_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 6 juin 2022, 18:37, =
Robert LeBlanc &lt;<a href=3D"mailto:robert@leblancnet.us" target=3D"_blank=
" rel=3D"noreferrer">robert@leblancnet.us</a>&gt; a =C3=A9crit=C2=A0:<br></=
div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">GRUB uses a static source TCP port and i=
ncrements for each new<br>
connection. When rapidly restarting GRUB this can cause issues with some<br=
>
firewalls that suspect that a reply attack is happening. In addition<br>
GRUB does not ACK the last FIN,ACK when booting the kernel and initrd<br>
from HTTP for example. This cause the remote HTTP server to keep the TCP<br=
>
session in TIME_WAIT and reject new connections from the same port<br>
combination when restarted quickly. This helps to work around both<br>
problems by shifting the source port by a small amount based on time.<br>
<br>
The missing final ACK should also be addressed, but I&#39;m not sure how to=
<br>
resolve that.<br>
<br>
Signed-off-by: Robert LeBlanc &lt;<a href=3D"mailto:robert@leblancnet.us" r=
el=3D"noreferrer noreferrer" target=3D"_blank">robert@leblancnet.us</a>&gt;=
<br>
---<br>
=C2=A0grub-core/net/tcp.c | 4 ++--<br>
=C2=A01 file changed, 2 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/grub-core/net/tcp.c b/grub-core/net/tcp.c<br>
index 93dee0caa..2eefd3168 100644<br>
--- a/grub-core/net/tcp.c<br>
+++ b/grub-core/net/tcp.c<br>
@@ -569,7 +569,7 @@ grub_net_tcp_open (char *server,<br>
=C2=A0 =C2=A0struct grub_net_network_level_interface *inf;<br>
=C2=A0 =C2=A0grub_net_network_level_address_t gateway;<br>
=C2=A0 =C2=A0grub_net_tcp_socket_t socket;<br>
-=C2=A0 static grub_uint16_t in_port =3D 21550;<br>
+=C2=A0 grub_uint16_t in_port =3D 21550 + grub_get_time_ms () % 256;<br>
=C2=A0 =C2=A0struct grub_net_buff *nb;<br>
=C2=A0 =C2=A0struct tcphdr *tcph;<br>
=C2=A0 =C2=A0int i;<br>
@@ -603,7 +603,7 @@ grub_net_tcp_open (char *server,<br>
=C2=A0 =C2=A0socket-&gt;inf =3D inf;<br>
=C2=A0 =C2=A0socket-&gt;out_nla =3D addr;<br>
=C2=A0 =C2=A0socket-&gt;ll_target_addr =3D ll_target_addr;<br>
-=C2=A0 socket-&gt;in_port =3D in_port++;<br>
+=C2=A0 socket-&gt;in_port =3D in_port;<br>
=C2=A0 =C2=A0socket-&gt;recv_hook =3D recv_hook;<br>
=C2=A0 =C2=A0socket-&gt;error_hook =3D error_hook;<br>
=C2=A0 =C2=A0socket-&gt;fin_hook =3D fin_hook;<br>
-- <br>
2.35.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div>
</blockquote></div></div></div>

--000000000000db442d05e0cac472--

