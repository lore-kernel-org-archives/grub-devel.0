Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oWuBa-0001Xr-Ow
	for mharc-grub-devel@gnu.org; Sat, 10 Sep 2022 02:41:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52164)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nfieraru@gmail.com>)
 id 1oWuBN-0001XB-G5
 for grub-devel@gnu.org; Sat, 10 Sep 2022 02:41:40 -0400
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f]:53091)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nfieraru@gmail.com>)
 id 1oWuBL-0007Ez-T1
 for grub-devel@gnu.org; Sat, 10 Sep 2022 02:41:37 -0400
Received: by mail-pj1-x102f.google.com with SMTP id pj10so3369579pjb.2
 for <grub-devel@gnu.org>; Fri, 09 Sep 2022 23:41:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date; bh=oy5cbxYpKP7oNzr/k/YobYPutG7ITuB+uwMGW+F9NgA=;
 b=Qd5fSpVIblh204s0cw8lUYkcrgcLumnAXTUzQEbrbUjVgkyZ5+9VkjK234l6mQSDkK
 1OnS/UUK4Ez/e4itaYdvVqlpKaAAlcD6oQKtNiUPh8km9vfXlqnpGpjmLIWgoWiHFL1Y
 u5fV1Rd+JAdFy5+F6eKU+8vrVThus0l2FjCsc0Ihagng3GGpdUbavv15GIf/xhjmtQL1
 5y4Pt1OAxUV7GS5lgjrlb9OLELfjsiKZ8W/fTDtbvmMttWgul88geF1oEW5eNpntGUjs
 FcM4W5o4HPjWShFpC7tDYHgrI5KgOF0kfzDt6NT1+y8wu0NpE64QWt7MH476Cy1X99VP
 uEAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date;
 bh=oy5cbxYpKP7oNzr/k/YobYPutG7ITuB+uwMGW+F9NgA=;
 b=M3zBhONnbKy1v5lhfs4LuPbCuXTs6wqFxoZeEnG26PBl5913nlO8bJX2bLHGmsz0YX
 k8TBZG4SFNjjfGb+ZQXOCHDTbtv1Njku7ul1WArJDfbfdU9PA6zr1F7VXVlR+28j7v6J
 dcu04wet+Vhf9ViMzd8G9zxRC1+3+GlxdC/U28L5z9pj4Xpjhc6twmgTy2FW4WAGyV4o
 YB2SOzAl1GVauB9dep3tE8npw0AUU3KOZuObewbgv8Mec0AmJF+LEC+EW8AjxO6HeSoT
 pv2YCjWlhy0dPXqV+OKGtz6zkScdlZ/Hmrw86xqvSj8QnkPoY53ymlZYTe6w/Nw4zaTD
 qF8A==
X-Gm-Message-State: ACgBeo1OGoL1nq/Rt1s3G68i+Gr7gllLgIgPJw8kYVmh3btEZ2qOoGUf
 1069YkutWx3HXjAOyQ1qhuQCDnxtKbn+KjNYEpx1Tez0
X-Google-Smtp-Source: AA6agR7/3yVyYyxy0yn7QQCeSLDwWULiqC4w64XLriRFTX84JhtqwgPQPPjexLQOExMwHGhOazO9KlOtM2oO2JqxJl4=
X-Received: by 2002:a17:902:f712:b0:171:29d0:6f9f with SMTP id
 h18-20020a170902f71200b0017129d06f9fmr17389014plo.84.1662792092028; Fri, 09
 Sep 2022 23:41:32 -0700 (PDT)
MIME-Version: 1.0
From: Nick F <nfieraru@gmail.com>
Date: Sat, 10 Sep 2022 16:41:21 +1000
Message-ID: <CAJC=hwfyOhjLu3m4zbVOjSrEOfxXJNeuB5RxRT_qTYpFj+wBTw@mail.gmail.com>
Subject: Suggestion for grub beep notification
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000fb171605e84cf397"
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=nfieraru@gmail.com; helo=mail-pj1-x102f.google.com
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
X-List-Received-Date: Sat, 10 Sep 2022 06:41:45 -0000

--000000000000fb171605e84cf397
Content-Type: text/plain; charset="UTF-8"

Hi guys,

I am using grub to book a dual OS computer. When I start/restart the
computer, I want to be notified by a beep, so I can make the OS selection.
I enabled the beep by uncommenting the line GRUB_INIT_TUNE in
/etc/default/grub but the beep comes up a few seconds before the grub  menu
is displayed. While this is not a big issue, is it possible to change some
configuration so that the beep happens after the start menu is displayed?
It doesn't make much sense to me to have a beep then look at the black
screen for five seconds or more before I can make a selection.
 I use OpenSuse Leap 15.4 in case it matters.

Kind regards,
Nicolae

--000000000000fb171605e84cf397
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi guys,<div><br><div>I am using grub to book a dual OS co=
mputer. When I start/restart the computer, I want to be notified by a beep,=
 so I can make the OS selection. I enabled the beep by uncommenting the lin=
e GRUB_INIT_TUNE in /etc/default/grub but the beep comes up a few seconds b=
efore the grub=C2=A0 menu is displayed. While this is not a big issue, is i=
t possible to change some configuration so that the beep happens after the =
start menu is displayed? It doesn&#39;t=C2=A0make much sense to me to=C2=A0=
have a beep then look at the black screen for five seconds or more before I=
 can make a selection.</div><div>=C2=A0I use OpenSuse Leap 15.4 in case it =
matters.</div><div><br></div><div>Kind regards,</div><div>Nicolae</div></di=
v></div>

--000000000000fb171605e84cf397--

