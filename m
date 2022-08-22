Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oQFMh-0003Pq-M2
	for mharc-grub-devel@gnu.org; Mon, 22 Aug 2022 17:53:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41162)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1oQFMf-0003Pi-Q1
 for grub-devel@gnu.org; Mon, 22 Aug 2022 17:53:45 -0400
Received: from mail-vs1-xe2c.google.com ([2607:f8b0:4864:20::e2c]:47064)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1oQFMd-0008Gk-Sv
 for grub-devel@gnu.org; Mon, 22 Aug 2022 17:53:45 -0400
Received: by mail-vs1-xe2c.google.com with SMTP id d126so12642183vsd.13
 for <grub-devel@gnu.org>; Mon, 22 Aug 2022 14:53:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=leblancnet-us.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc;
 bh=zu/F5MWmA5N+L6TDly9jlUndhmyhCroba0/mIEGYBj0=;
 b=4J7HRlajMn0UCD6PMvOM2lSbTMDRhldTnsS4Xh09SgC2NTI3Izi2/BVcK4Rlqfqv1z
 1YPLEwakVP2RxbHWG63qUWOoH4W6B/GiyMBLxHELZkPafWWe3T5pJxJ8XzzcU5HLQvMI
 6n3CJJ4AOe/4yibFY5Eoi08xFgXBy/ApyKOVIpFi/6gjJJIu36WVsU4ee1KYqmdve9dw
 iERREieaswaHjUVspJX05gF8NKJkU+PzKFpuHFMkaPxTnv2O2jO1RLrSseP+63x7aC4D
 2s4xDhR3yQ1VxaP/BZSY/Ule9R/ATclJXDW6WU3rPZnwik9kvgX56/2S3/ccd7qQgEhZ
 CJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc;
 bh=zu/F5MWmA5N+L6TDly9jlUndhmyhCroba0/mIEGYBj0=;
 b=gFrlu55pyzD3W14qfFsHR5R6n42GrrD5CM/1Bme8IUGZrsL932KE7c/MenajQL+088
 J2f+GQQ0LyYdGLxuXsNXMDXHuzSGU5SIzGayqR9oH63k1XmlYbTFLHIOH1fQnYf0urN+
 EY/+rFuRCyP2B4NzYLCLtQxT52RCTEB39jxe283hVW4LlVdMcm8hiNJoIysVDLrX9/s7
 afZlO9+2GdpNd2UTLKNZdZAseWhe1wqsSa4EKdk9Kh+hQgx4HuvYYthyt2tQajSnaMNb
 eVeIo7oylQXkQWC34h8GHj5xInVQFNIz8MvYfQraR98tb6+OiLckZMYXbbYXvTZ5R0Kz
 P/dA==
X-Gm-Message-State: ACgBeo3XCciBSi1DVF99SqbZFcZrRPUdFD42tJE6OC93bXI3dH7WoJgK
 lSJfZ7sIZP2yPfIgJ/UWQdHjjVVjFGuWrjyfArUNwEFOmcY=
X-Google-Smtp-Source: AA6agR4znxSGQQlkFPX0RHTqjVPjuziToyaQKT1gCk9JUzLFHuiihPrF6zGdWhQPwuawg82CpOCaN70poolXbppZcN0=
X-Received: by 2002:a67:d986:0:b0:390:44b4:ce69 with SMTP id
 u6-20020a67d986000000b0039044b4ce69mr4076920vsj.39.1661205221975; Mon, 22 Aug
 2022 14:53:41 -0700 (PDT)
MIME-Version: 1.0
References: <20220606163656.1044299-1-robert@leblancnet.us>
 <CAEaD8JNQ6W5VQXOLLzg+OxyO-dLz4digs3nSQLoO1jjDUGY-KQ@mail.gmail.com>
 <CAEaD8JPNh9Kvmz-zdKGbBOCPMOHg3FaSoWQ4K7cF58mD8+UUvw@mail.gmail.com>
 <CAANLjFpdTPanO5rOu-EdOY9AG=oBAeRoZ1QFRd_viefx8+evTw@mail.gmail.com>
In-Reply-To: <CAANLjFpdTPanO5rOu-EdOY9AG=oBAeRoZ1QFRd_viefx8+evTw@mail.gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Mon, 22 Aug 2022 15:53:31 -0600
Message-ID: <CAANLjFqYZzTwo6FjWS+Ferm5xrB=ZUzc4TCvye13ZCJWD-sAUw@mail.gmail.com>
Subject: Re: [PATCH] Add some randomness to TCP source port selection.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2c;
 envelope-from=robert@leblancnet.us; helo=mail-vs1-xe2c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 22 Aug 2022 21:53:46 -0000

Anyone willing to implement this in a better way?

Thank you,
Robert LeBlanc
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1

----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1


On Tue, Jun 14, 2022 at 7:19 AM Robert LeBlanc <robert@leblancnet.us> wrote=
:
>
> Thanks.
>
> I had trouble using the clock to seed the random number generator due to =
some dependency issues. I'm not strong enough in C to figure that out with =
the limited GRUB libraries (since standard libraries are not used), so I di=
d what I could to show the intended behavior. Please feel free to submit a =
much better patch as I don't have the expertise to do so.
>
> Thank you,
> Robert LeBlanc
>
> Sent from a mobile device, please excuse any typos.
>
> On Mon, Jun 6, 2022, 11:27 AM Vladimir 'phcoder' Serbinenko <phcoder@gmai=
l.com> wrote:
>>
>>
>>
>> Le lun. 6 juin 2022, 19:25, Vladimir 'phcoder' Serbinenko <phcoder@gmail=
.com> a =C3=A9crit :
>>>
>>> 256 is a bad modulo. A prime would be a much better one for those purpo=
ses. Also get_time_ms counts up from arbitrary point in time, often boot. I=
 suggest using some combination of etc
>>
>> RTC, not etc
>>>
>>>
>>>  and get_time to seed an LFSR algorithm
>>>
>>> Le lun. 6 juin 2022, 18:37, Robert LeBlanc <robert@leblancnet.us> a =C3=
=A9crit :
>>>>
>>>> GRUB uses a static source TCP port and increments for each new
>>>> connection. When rapidly restarting GRUB this can cause issues with so=
me
>>>> firewalls that suspect that a reply attack is happening. In addition
>>>> GRUB does not ACK the last FIN,ACK when booting the kernel and initrd
>>>> from HTTP for example. This cause the remote HTTP server to keep the T=
CP
>>>> session in TIME_WAIT and reject new connections from the same port
>>>> combination when restarted quickly. This helps to work around both
>>>> problems by shifting the source port by a small amount based on time.
>>>>
>>>> The missing final ACK should also be addressed, but I'm not sure how t=
o
>>>> resolve that.
>>>>
>>>> Signed-off-by: Robert LeBlanc <robert@leblancnet.us>
>>>> ---
>>>>  grub-core/net/tcp.c | 4 ++--
>>>>  1 file changed, 2 insertions(+), 2 deletions(-)
>>>>
>>>> diff --git a/grub-core/net/tcp.c b/grub-core/net/tcp.c
>>>> index 93dee0caa..2eefd3168 100644
>>>> --- a/grub-core/net/tcp.c
>>>> +++ b/grub-core/net/tcp.c
>>>> @@ -569,7 +569,7 @@ grub_net_tcp_open (char *server,
>>>>    struct grub_net_network_level_interface *inf;
>>>>    grub_net_network_level_address_t gateway;
>>>>    grub_net_tcp_socket_t socket;
>>>> -  static grub_uint16_t in_port =3D 21550;
>>>> +  grub_uint16_t in_port =3D 21550 + grub_get_time_ms () % 256;
>>>>    struct grub_net_buff *nb;
>>>>    struct tcphdr *tcph;
>>>>    int i;
>>>> @@ -603,7 +603,7 @@ grub_net_tcp_open (char *server,
>>>>    socket->inf =3D inf;
>>>>    socket->out_nla =3D addr;
>>>>    socket->ll_target_addr =3D ll_target_addr;
>>>> -  socket->in_port =3D in_port++;
>>>> +  socket->in_port =3D in_port;
>>>>    socket->recv_hook =3D recv_hook;
>>>>    socket->error_hook =3D error_hook;
>>>>    socket->fin_hook =3D fin_hook;
>>>> --
>>>> 2.35.1
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel

