Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o16SP-0001MU-Iy
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 09:19:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34900)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1o16SO-0001Kc-7k
 for grub-devel@gnu.org; Tue, 14 Jun 2022 09:19:44 -0400
Received: from mail-vk1-xa30.google.com ([2607:f8b0:4864:20::a30]:41745)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1o16SG-0002qW-DL
 for grub-devel@gnu.org; Tue, 14 Jun 2022 09:19:43 -0400
Received: by mail-vk1-xa30.google.com with SMTP id q186so4012719vkh.8
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 06:19:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=leblancnet-us.20210112.gappssmtp.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=+ythOkAtrob4ePiBon4b4VsnC/Bwjo8Ah6PVAx9vQFw=;
 b=FL70K0nYep7Nldjm6SwqP3AGbcKLt0KYcWQzMPKRYLp+n3ldTzT9pCZgCHB+nbTlhp
 laiD/zcY8i5/UmbN6/ai2igpmlg6BravlhkPT1vxcMagU1nBzMKSMr87FHw+5nDgLK2D
 0UyotCKwJSQXSY1f2mu/p7/imQ/3yRysvMV1kyaELX6SppHOuoqLz6GUYszlUk7DuBbH
 fV/MxRlZbAkukzyFWqe0LuRPIwu15mza+uvpOiGWdz7lr23cIVlBmiYj8J5sjnXjbEPe
 f+/wgE6m+FA+rdw7L1wTOybRBmP/7O6MlqS5L3OXvm/reRJM7bUdgt+5woQ8Uf5N76t6
 S7Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=+ythOkAtrob4ePiBon4b4VsnC/Bwjo8Ah6PVAx9vQFw=;
 b=zGrGKCp/CFucwC2RKMSZ8x61e1ej60EtFp4f4VHQ8lUHOBv/gXqOsknyrQN+3o8Re2
 s0YF4eBwX5oqEX4L1t1OFmweIrAVAFZcWAfZKMbVUtymxXxla4WSsKgNVEk23a6Q8waZ
 nbntoTUzo2wB/RiMAbURk4vcbI+UMAwUd8wGCVdBAEc9tMG7EqBAkJfviXu/KMN/IngG
 KDIEef/0f9E+v+mhRw2eLKPZUYkMPU3L67RhQTQsd+jlY8RXrI9nPbUYDiy8DoQXsziP
 weJxiI/QPcjJcsFHER+uhW29SNB/Kxb8+gX40uBgxFitPkGW2QXYwVK0NhJB9RlR/KCG
 NCnw==
X-Gm-Message-State: AJIora+SQsJw7ZTM8jo2um2feXRJ2w2XV1oTQDZu9mDUzeV8Wtf7hQwC
 rqvml6t+lwmHqKl9QWJoernSJsAfOUwXwqJO+IfDuYU7YzU=
X-Google-Smtp-Source: AGRyM1vTeo6NzfkIjvS46DnT2RuvUWIiNU997S0Pk5BYCxlqpd/0bq8Gv9/fDun/+aLaz+Gp2vWkZv3vHNuO2f6zlZw=
X-Received: by 2002:a1f:a1c6:0:b0:35e:3f6a:b8b8 with SMTP id
 k189-20020a1fa1c6000000b0035e3f6ab8b8mr1898462vke.26.1655212774549; Tue, 14
 Jun 2022 06:19:34 -0700 (PDT)
MIME-Version: 1.0
References: <20220606163656.1044299-1-robert@leblancnet.us>
 <CAEaD8JNQ6W5VQXOLLzg+OxyO-dLz4digs3nSQLoO1jjDUGY-KQ@mail.gmail.com>
 <CAEaD8JPNh9Kvmz-zdKGbBOCPMOHg3FaSoWQ4K7cF58mD8+UUvw@mail.gmail.com>
In-Reply-To: <CAEaD8JPNh9Kvmz-zdKGbBOCPMOHg3FaSoWQ4K7cF58mD8+UUvw@mail.gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Tue, 14 Jun 2022 07:19:23 -0600
Message-ID: <CAANLjFpdTPanO5rOu-EdOY9AG=oBAeRoZ1QFRd_viefx8+evTw@mail.gmail.com>
Subject: Re: [PATCH] Add some randomness to TCP source port selection.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000747f6d05e1684143"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a30;
 envelope-from=robert@leblancnet.us; helo=mail-vk1-xa30.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Tue, 14 Jun 2022 13:19:44 -0000

--000000000000747f6d05e1684143
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks.

I had trouble using the clock to seed the random number generator due to
some dependency issues. I'm not strong enough in C to figure that out with
the limited GRUB libraries (since standard libraries are not used), so I
did what I could to show the intended behavior. Please feel free to submit
a much better patch as I don't have the expertise to do so.

Thank you,
Robert LeBlanc

Sent from a mobile device, please excuse any typos.

On Mon, Jun 6, 2022, 11:27 AM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> Le lun. 6 juin 2022, 19:25, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> a =C3=A9crit :
>
>> 256 is a bad modulo. A prime would be a much better one for those
>> purposes. Also get_time_ms counts up from arbitrary point in time, often
>> boot. I suggest using some combination of etc
>>
> RTC, not etc
>
>>
>>  and get_time to seed an LFSR algorithm
>>
>> Le lun. 6 juin 2022, 18:37, Robert LeBlanc <robert@leblancnet.us> a
>> =C3=A9crit :
>>
>>> GRUB uses a static source TCP port and increments for each new
>>> connection. When rapidly restarting GRUB this can cause issues with som=
e
>>> firewalls that suspect that a reply attack is happening. In addition
>>> GRUB does not ACK the last FIN,ACK when booting the kernel and initrd
>>> from HTTP for example. This cause the remote HTTP server to keep the TC=
P
>>> session in TIME_WAIT and reject new connections from the same port
>>> combination when restarted quickly. This helps to work around both
>>> problems by shifting the source port by a small amount based on time.
>>>
>>> The missing final ACK should also be addressed, but I'm not sure how to
>>> resolve that.
>>>
>>> Signed-off-by: Robert LeBlanc <robert@leblancnet.us>
>>> ---
>>>  grub-core/net/tcp.c | 4 ++--
>>>  1 file changed, 2 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/grub-core/net/tcp.c b/grub-core/net/tcp.c
>>> index 93dee0caa..2eefd3168 100644
>>> --- a/grub-core/net/tcp.c
>>> +++ b/grub-core/net/tcp.c
>>> @@ -569,7 +569,7 @@ grub_net_tcp_open (char *server,
>>>    struct grub_net_network_level_interface *inf;
>>>    grub_net_network_level_address_t gateway;
>>>    grub_net_tcp_socket_t socket;
>>> -  static grub_uint16_t in_port =3D 21550;
>>> +  grub_uint16_t in_port =3D 21550 + grub_get_time_ms () % 256;
>>>    struct grub_net_buff *nb;
>>>    struct tcphdr *tcph;
>>>    int i;
>>> @@ -603,7 +603,7 @@ grub_net_tcp_open (char *server,
>>>    socket->inf =3D inf;
>>>    socket->out_nla =3D addr;
>>>    socket->ll_target_addr =3D ll_target_addr;
>>> -  socket->in_port =3D in_port++;
>>> +  socket->in_port =3D in_port;
>>>    socket->recv_hook =3D recv_hook;
>>>    socket->error_hook =3D error_hook;
>>>    socket->fin_hook =3D fin_hook;
>>> --
>>> 2.35.1
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000747f6d05e1684143
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Thanks.<div dir=3D"auto"><br></div><div dir=3D"auto">I ha=
d trouble using the clock to seed the random number generator due to some d=
ependency issues. I&#39;m not strong enough in C to figure that out with th=
e limited GRUB libraries (since standard libraries are not used), so I did =
what I could to show the intended behavior. Please feel free to submit a mu=
ch better patch as I don&#39;t have the expertise to do so.</div><div dir=
=3D"auto"><br></div><div dir=3D"auto">Thank you,</div><div dir=3D"auto">Rob=
ert LeBlanc<br><br><div data-smartmail=3D"gmail_signature" dir=3D"auto">Sen=
t from a mobile device, please excuse any typos.</div></div></div><br><div =
class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Jun 6, =
2022, 11:27 AM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:=
phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex"><div dir=3D"auto"><div><br><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">Le lun. 6 juin 2022, 19:25, Vladimir =
&#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" targe=
t=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto">256 is a bad=
 modulo. A prime would be a much better one for those purposes. Also get_ti=
me_ms counts up from arbitrary point in time, often boot. I suggest using s=
ome combination of etc</div><div dir=3D"auto"></div></blockquote></div></di=
v><div>RTC, not etc</div><div><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><div dir=3D"auto"><br></div><div dir=3D"auto">=C2=A0and get_t=
ime to seed an LFSR algorithm</div><br><div class=3D"gmail_quote"><div dir=
=3D"ltr" class=3D"gmail_attr">Le lun. 6 juin 2022, 18:37, Robert LeBlanc &l=
t;<a href=3D"mailto:robert@leblancnet.us" rel=3D"noreferrer noreferrer" tar=
get=3D"_blank">robert@leblancnet.us</a>&gt; a =C3=A9crit=C2=A0:<br></div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex">GRUB uses a static source TCP port and increme=
nts for each new<br>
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
el=3D"noreferrer noreferrer noreferrer" target=3D"_blank">robert@leblancnet=
.us</a>&gt;<br>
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
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer noreferr=
er" target=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.=
org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>
</blockquote></div></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000747f6d05e1684143--

