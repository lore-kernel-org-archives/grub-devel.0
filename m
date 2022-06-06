Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nyGUF-0008HF-IS
	for mharc-grub-devel@gnu.org; Mon, 06 Jun 2022 13:25:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35724)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nyGUE-0008Fo-QC
 for grub-devel@gnu.org; Mon, 06 Jun 2022 13:25:54 -0400
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636]:37698)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nyGU8-0003cZ-Hz
 for grub-devel@gnu.org; Mon, 06 Jun 2022 13:25:51 -0400
Received: by mail-ej1-x636.google.com with SMTP id gl15so16418276ejb.4
 for <grub-devel@gnu.org>; Mon, 06 Jun 2022 10:25:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=unl+tpy1qNPPkzuCiYhco2CaqGR4OXVkwYgtDkFtUFY=;
 b=YS9i0mJlcSz6TRKZOVCIboCD/WFsMzVQLlP1vcXkilZZaeHZXsS6AtJaqf5Wr5DIQV
 w3CJ3mQHsD9tVQ4CQVISJgA9gEExT3z3Ih8kgxTU8omeThjgwQDCU1pKFaoKVCHklU9x
 dUEpaSg7h/qjgVSAss7y0EpktTDgJnQCLlHJv6D/Qaq4dORQ2v084uNv5BPwsMgn0ffr
 litdW1Y2SSr2sL3/QgnpQi6Hb2izS66fyoO1qXSxWsbmkKKf8I/Gdixrl+sHdwpto/AN
 kADXFydW3bkE8GtY0XMyyDwX/lHqf1e4+OBcw7Et3SLmodguYXiyu2OSWopUjAR/oUMo
 E6IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=unl+tpy1qNPPkzuCiYhco2CaqGR4OXVkwYgtDkFtUFY=;
 b=J7WpFQUdCpJy4BgwUl+dDJP5opArM4CU6tCY4P6opw2+4u5zpzuER5qHk3Myx9I91y
 dnVXF4USYxTw1/5PLiQnTSwSktfw0jWOyysm1xNHLIGBdt0nkzS9Qrx8DJ9hDFI8W/o4
 adrJxn5wp3VxqElFP/+/k0M8aTX4IABMn9/KK0+Lc9RxB80+dBBEgcUnIi0FyLN0Mt8U
 QwQz6Ozj25uvX5U3kOnjYJ7RUCO4vNqZ3zdVeSrLb6I3u5oTtA+9/MIZ+fYxiPbQAHGT
 6ybzWelhA6mPlSmFqDayBLFV9xus74m+lpu+1Ev8KGTC8uDj99+byS+gnpuDQzNCcZXe
 mz+w==
X-Gm-Message-State: AOAM533/jHbwP3W1R88D9RHa94DQACMhJYiOk7n+HFXwjzPpvUXi1HPo
 uTSfjjJ17jpMY2GqzHdh1m9UDVqvQHRbAYs2VR62shT7
X-Google-Smtp-Source: ABdhPJwqeXlcKMuh0vi7PxroQUDf9Z/bKwIiD+QdGhwkjfSFNPC0Y0GrngRKzlcnbbq1NZBKYekh/+NHPWu2YfyWbnU=
X-Received: by 2002:a17:906:f2d7:b0:710:54d3:f052 with SMTP id
 gz23-20020a170906f2d700b0071054d3f052mr13694748ejb.599.1654536345418; Mon, 06
 Jun 2022 10:25:45 -0700 (PDT)
MIME-Version: 1.0
References: <20220606163656.1044299-1-robert@leblancnet.us>
In-Reply-To: <20220606163656.1044299-1-robert@leblancnet.us>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 6 Jun 2022 19:25:32 +0200
Message-ID: <CAEaD8JNQ6W5VQXOLLzg+OxyO-dLz4digs3nSQLoO1jjDUGY-KQ@mail.gmail.com>
Subject: Re: [PATCH] Add some randomness to TCP source port selection.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Robert LeBlanc <robert@leblancnet.us>
Content-Type: multipart/alternative; boundary="0000000000002302c705e0cac373"
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x636.google.com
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
X-List-Received-Date: Mon, 06 Jun 2022 17:25:55 -0000

--0000000000002302c705e0cac373
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

256 is a bad modulo. A prime would be a much better one for those purposes.
Also get_time_ms counts up from arbitrary point in time, often boot. I
suggest using some combination of etc and get_time to seed an LFSR algorith=
m

Le lun. 6 juin 2022, 18:37, Robert LeBlanc <robert@leblancnet.us> a =C3=A9c=
rit :

> GRUB uses a static source TCP port and increments for each new
> connection. When rapidly restarting GRUB this can cause issues with some
> firewalls that suspect that a reply attack is happening. In addition
> GRUB does not ACK the last FIN,ACK when booting the kernel and initrd
> from HTTP for example. This cause the remote HTTP server to keep the TCP
> session in TIME_WAIT and reject new connections from the same port
> combination when restarted quickly. This helps to work around both
> problems by shifting the source port by a small amount based on time.
>
> The missing final ACK should also be addressed, but I'm not sure how to
> resolve that.
>
> Signed-off-by: Robert LeBlanc <robert@leblancnet.us>
> ---
>  grub-core/net/tcp.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/net/tcp.c b/grub-core/net/tcp.c
> index 93dee0caa..2eefd3168 100644
> --- a/grub-core/net/tcp.c
> +++ b/grub-core/net/tcp.c
> @@ -569,7 +569,7 @@ grub_net_tcp_open (char *server,
>    struct grub_net_network_level_interface *inf;
>    grub_net_network_level_address_t gateway;
>    grub_net_tcp_socket_t socket;
> -  static grub_uint16_t in_port =3D 21550;
> +  grub_uint16_t in_port =3D 21550 + grub_get_time_ms () % 256;
>    struct grub_net_buff *nb;
>    struct tcphdr *tcph;
>    int i;
> @@ -603,7 +603,7 @@ grub_net_tcp_open (char *server,
>    socket->inf =3D inf;
>    socket->out_nla =3D addr;
>    socket->ll_target_addr =3D ll_target_addr;
> -  socket->in_port =3D in_port++;
> +  socket->in_port =3D in_port;
>    socket->recv_hook =3D recv_hook;
>    socket->error_hook =3D error_hook;
>    socket->fin_hook =3D fin_hook;
> --
> 2.35.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000002302c705e0cac373
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">256 is a bad modulo. A prime would be a much better one f=
or those purposes. Also get_time_ms counts up from arbitrary point in time,=
 often boot. I suggest using some combination of etc and get_time to seed a=
n LFSR algorithm</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">Le lun. 6 juin 2022, 18:37, Robert LeBlanc &lt;<a href=3D"m=
ailto:robert@leblancnet.us">robert@leblancnet.us</a>&gt; a =C3=A9crit=C2=A0=
:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex">GRUB uses a static source TCP por=
t and increments for each new<br>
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
Signed-off-by: Robert LeBlanc &lt;<a href=3D"mailto:robert@leblancnet.us" t=
arget=3D"_blank" rel=3D"noreferrer">robert@leblancnet.us</a>&gt;<br>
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
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000002302c705e0cac373--

