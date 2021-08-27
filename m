Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJVo0-00062W-W4
	for mharc-grub-devel@gnu.org; Fri, 27 Aug 2021 02:57:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49070)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manikandanbarry@gmail.com>)
 id 1mJSPn-00042f-GR
 for grub-devel@gnu.org; Thu, 26 Aug 2021 23:20:23 -0400
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730]:46976)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manikandanbarry@gmail.com>)
 id 1mJSPm-0007mO-05
 for grub-devel@gnu.org; Thu, 26 Aug 2021 23:20:23 -0400
Received: by mail-qk1-x730.google.com with SMTP id m21so5776759qkm.13
 for <grub-devel@gnu.org>; Thu, 26 Aug 2021 20:20:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=Y+NmnKosWJW4twtGIG42WzJHc5fLQ64T3pYLZuChI+o=;
 b=BAyCzaY6HGwixG4woZBEVrSQGOxmrbdiXQwoh2ifB7nm/mrprTFljNqgSbsRxbPo9b
 zQn0UsgMCvlKxy2sJ0fER3/PJ3s9PE5QbSQjg9HsxjUge9CKwk53rzP9xaZZUfvcp4YK
 zNYBODPJmWevpk0JNArmgr7fcgYrnSRZshtXn+UU8J3xSu9cT3wnJ1cTCXqeq3WUHPQn
 iLDsMIVJV/9QbnnggGsA9tbQzSlE7cKs14mFEJQmI8wcVkLlgD4Yr+uGIMmBTT7R7IrI
 nMV86F1CA3yppeyDTSORO+ZWiXI0tlYafk1KS1uzEyUzfGW1zYYlbUL0IArp7Tx4X8xP
 5YyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=Y+NmnKosWJW4twtGIG42WzJHc5fLQ64T3pYLZuChI+o=;
 b=tF110WZgm6xMQg/j2LoT+IJoMSCQgMJ8EaKBEJE5IKrvOmeRzOZBiy6qosdERut+CS
 Pmsr2N/9/x6JP5BPa043Is2qcUGSCuZqsF1BoWduaH44DH8ahsnavAXsdK0T4pr3hNQI
 oDDGjihLPKe3zdajjatxI28HapatiqNC1YIlkJD9QrQdoLlEWHfipRalO/FBJbPV+8Hn
 Wr80uf6f6FkSEszTTeX6Z4f/8eoYp+wRPdfBb6zWnHf/je6fnr5OgFTcBMHX8K6MNwJo
 GhvnGH0YjX3mnzi7JbKEURX4PIq7eSt4JvuN9U6qZMt+giouT6RKrl4aDyucPYpZfF20
 Eogw==
X-Gm-Message-State: AOAM5321pkJTHyhTQktLvEO4P8k+OzIDBG4H1wwXWMUo/tQigLRJAArN
 wSbA9FmloLrgj4JrvUO/bMGLtYjDS9aQnZM0z0JsYu2+
X-Google-Smtp-Source: ABdhPJwQJ6AS9TDWQuWbtpwQ0WCbH/idbwMBsJxB3wd+d08dCQChLfPMnfUD+Y8eF8LE7VuSvnQvpau6BEVHbMRfGJ8=
X-Received: by 2002:a05:620a:1398:: with SMTP id
 k24mr7117349qki.192.1630034419859; 
 Thu, 26 Aug 2021 20:20:19 -0700 (PDT)
MIME-Version: 1.0
From: Manikandan Srinivasan <manikandanbarry@gmail.com>
Date: Fri, 27 Aug 2021 08:50:08 +0530
Message-ID: <CAJLhLbebo0-iinT1dJyp1croa_kxgMZD1dvJTx5cnBvJ3PPMZg@mail.gmail.com>
Subject: Regrading manual installation of GRUB in oracle linux
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="00000000000091429005ca81f647"
Received-SPF: pass client-ip=2607:f8b0:4864:20::730;
 envelope-from=manikandanbarry@gmail.com; helo=mail-qk1-x730.google.com
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) BAYES_20=-0.001, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 27 Aug 2021 02:57:35 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Aug 2021 03:20:23 -0000

--00000000000091429005ca81f647
Content-Type: text/plain; charset="UTF-8"

Respected developers,
I have installed oracle linux 8.4 into my system. But now I am not able to
access my Windows 10 OS. I am stuck in oracle linux. I tried to install
GRUB manually. but it shows commands are  not found in the bash. I tried
out yum install grub . it shows grub doesn't match any arguments. Please
help me out.
Thank you in advance

--00000000000091429005ca81f647
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Respected developers,</div><div>I have installed orac=
le linux 8.4 into my system. But now I am not able to access my Windows 10 =
OS. I am stuck in oracle linux. I tried to install GRUB manually. but it sh=
ows commands are=C2=A0 not found in the bash. I tried out yum install grub =
. it shows grub doesn&#39;t match any arguments. Please help me out.</div><=
div>Thank you in advance<br> </div></div>

--00000000000091429005ca81f647--

