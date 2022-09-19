Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oaMuh-00020F-Fl
	for mharc-grub-devel@gnu.org; Mon, 19 Sep 2022 15:58:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58260)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <petaflops@gmail.com>)
 id 1oaLWn-0001kx-AB
 for grub-devel@gnu.org; Mon, 19 Sep 2022 14:29:58 -0400
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134]:38856)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <petaflops@gmail.com>)
 id 1oaLWW-0003A8-Ua
 for grub-devel@gnu.org; Mon, 19 Sep 2022 14:29:56 -0400
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-3321c2a8d4cso245877b3.5
 for <grub-devel@gnu.org>; Mon, 19 Sep 2022 11:29:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date; bh=4fVrLlUgvTPgNydyfbQH8FuFsCyAp/s5PLHS85CMjvQ=;
 b=eGlM3KNxr9RA0znh/bR0A+WyefHx1uy6pd7czp56Gfo0+RbS6qNHMUC1NGsFprUBG/
 bKmeBG3SceYUuzIxvCCVq7/wcJvtKLlTeXnjLaPOySogNB2CKcFToFkvvHDM3F4u0MeS
 1KpoEDz6VMo+5S/VZa0KkAudXqOGx6XI1vBnz5YOAVwiYXGtVrf4q82wa8SUiw9gAkn/
 L9dQzin3KMpSlTqxeOz7Ww2UWSFWTJTrJreHw/apNaNd7C6TdEOtOLpCgRUy1QkEqLYw
 BI6yyN9VA6gFVEwr7qYD9DnsnFYSsvTkOU92K3Ol/McVU2kvFcilAQk5ChzK+qD5R+/E
 u05Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date;
 bh=4fVrLlUgvTPgNydyfbQH8FuFsCyAp/s5PLHS85CMjvQ=;
 b=CZgAc946+CKGbKk2TNYHH09dAzcnipf4chWJiLZXVMTeRmLkvJdrxRpqDEVDE2/CqC
 4GcYJIei8OiZD0UP3ZQWh595P4pxWTPcrKcuk0sWK3h/dqnq6FtwK1qaWT7IZlvGRWkG
 lFX18NXQh+lgIOeWHfJom0bZk6bQwPa6SrXBHF+xaBbfOEdphQzUobWDJFyEOLw8ZYkt
 g8wOoJ0mbANu0EP7VYNyAylla8IljAUHt/CHXfXAvanw8nsn+U9ejo/UWxkMMMRQik/i
 K98/gtVMeNkJe11UhV4dkzHbgda0evt048auElIcqhdptgcXIVdJLOwKcBtD9QEyaGcW
 Hbhw==
X-Gm-Message-State: ACrzQf1d2WUT6hxmppYd3NnQedTkdsKBPVdxlPIJfzCe6H6iWfkOByef
 LKdoQ3s++isAoBIPpEbXqZZy430WWbItUcjI1BZ6lQw3sx0=
X-Google-Smtp-Source: AMsMyM6eyCbSdTffOsAcOroAWze8jcwtsxuGUW1CMwSrZSp2/35+5zDQxnbw6PLsjVz5LQcrg4eOHa3GWnYmX7zWVb8=
X-Received: by 2002:a81:1e97:0:b0:345:5eaa:ff99 with SMTP id
 e145-20020a811e97000000b003455eaaff99mr16302531ywe.194.1663612179173; Mon, 19
 Sep 2022 11:29:39 -0700 (PDT)
MIME-Version: 1.0
From: "PetaFLOPS Computing Ltd." <petaflops@gmail.com>
Date: Mon, 19 Sep 2022 20:29:18 +0200
Message-ID: <CAP_WnRwrvACX1TSTvcPcsyOGvwe7J=8O7iMSOV+AkXQtstm71g@mail.gmail.com>
Subject: error symbol 'grub_disk_native_sectors' not found
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000fbd9b505e90be401"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1134;
 envelope-from=petaflops@gmail.com; helo=mail-yw1-x1134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 19 Sep 2022 15:58:39 -0400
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
X-List-Received-Date: Mon, 19 Sep 2022 18:29:58 -0000

--000000000000fbd9b505e90be401
Content-Type: text/plain; charset="UTF-8"

Hello,

Please check this MX-Linux forum thread:

http://forum.mxlinux.org/viewtopic.php?p=696219

(my post there is #10)

as well as this earlier communication:

https://www.mail-archive.com/grub-devel@gnu.org/msg31333.html

Kind regards,

PanicanWhyasker

--000000000000fbd9b505e90be401
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><pre><code>Hello,<br><br></code></pre><pre><code>Please ch=
eck this MX-Linux forum thread:<br><br><a href=3D"http://forum.mxlinux.org/=
viewtopic.php?p=3D696219">http://forum.mxlinux.org/viewtopic.php?p=3D696219=
</a><br></code></pre><pre><code>(my post there is #10)<br></code></pre><pre=
><code>as well as this earlier communication:<br><br><a href=3D"https://www=
.mail-archive.com/grub-devel@gnu.org/msg31333.html">https://www.mail-archiv=
e.com/grub-devel@gnu.org/msg31333.html</a><br><br></code></pre><pre><code>K=
ind regards,<br><br></code></pre><pre><code>PanicanWhyasker<br></code></pre=
></div>

--000000000000fbd9b505e90be401--

