Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ncAbq-0003XH-Iy
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2022 14:42:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44856)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1ncAbp-0003Uk-8Z
 for grub-devel@gnu.org; Wed, 06 Apr 2022 14:42:25 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429]:46857)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1ncAbm-0000gv-Ss
 for grub-devel@gnu.org; Wed, 06 Apr 2022 14:42:24 -0400
Received: by mail-wr1-x429.google.com with SMTP id h4so4494281wrc.13
 for <grub-devel@gnu.org>; Wed, 06 Apr 2022 11:42:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=leblancnet-us.20210112.gappssmtp.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=BCt24j95KXpRTr0MRrS1dqTzC0RgpMtwkCrHtyOnVQQ=;
 b=Zwphu58yG9AMZls2tZ/n7a8xWmHakbsOWOnQrgTBtLKJ1zNsXIQdq4y0JoHjFFoN09
 iU4E6NcSFDd27Dq7PoJgts7/A3yAQaY5+mzIrdyL8ULNVfyRQAyyPB2ou4VhRa1ydFRw
 RZqfO2MbKeL1rMADphVq3ihBMqTw2Vxzz1hdvnW2X4bI4VLiiVewBwCGLVdjt8uJIyVP
 1PYLbzZ9ZXkXOlXGuRttjRPXXlPXuIZEAy+R5zwVZwBxAXFbKBTW37+QczJgAmBqiAYZ
 BkSRIxFp/5ysgFjS4sdsev5gcHodUd09RmRVhXb2ymTs4P3hPaMgKnq6avAymc8GqPlY
 Gvtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=BCt24j95KXpRTr0MRrS1dqTzC0RgpMtwkCrHtyOnVQQ=;
 b=bHXaFcRzv9JDJaqKBO5ykKweL8WRqbY/+MjyJvD8/7xzDnsbyzPq4JGlLPVuRIRvMe
 ovt+wXL5iz3jaMKDbJqHPYGIKigiOstXizOtaUaThnOqVuUXVdDHo1jtqgUWb5Hpap7D
 1Ivoy1s0W0vxXD9oofYBbKEPMPik0K++PZZFVDZ8mjGOLvG7dfcc6BjactIYSgO2LF9k
 sSE2pvZvomtXxV7xIikuaqN35ULimm78KP0lpXVrEeSwJjjjL96RlIQAe92Fm00ES/1h
 W9na4ArRBguDl7NxFCcm2aQvImiBwsJ6nJtuH+mLZI5r/jqD9DE8U5MViVZJGyeSZ6HT
 3xTw==
X-Gm-Message-State: AOAM530VYAxx4eZtwYe+TiUgjMF3my+4/6cQ/BQCwBtcYszQ6ESAcSI7
 PAp19NvbNwZW7BQAkgR1YByApeg13VrN8qRFPk86hW3EN7TRFQ==
X-Google-Smtp-Source: ABdhPJx9c2CCWrkYR5fxkX6lRO9r5So+PcFYhrYdKh8ZfkHxDBouudm9Qo03lpzKk2MuyBtW8QpNMDdH4PJkTEgFbps=
X-Received: by 2002:adf:f104:0:b0:206:bf2:a6ad with SMTP id
 r4-20020adff104000000b002060bf2a6admr7616310wro.591.1649270539887; Wed, 06
 Apr 2022 11:42:19 -0700 (PDT)
MIME-Version: 1.0
From: Robert LeBlanc <robert@leblancnet.us>
Date: Wed, 6 Apr 2022 12:42:09 -0600
Message-ID: <CAANLjFoLajspNUzHrogB0sKZzZ_d+6ivBnz3WVE_WfQ+uE9ZnA@mail.gmail.com>
Subject: Display MAC in theme
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=robert@leblancnet.us; helo=mail-wr1-x429.google.com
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
X-List-Received-Date: Wed, 06 Apr 2022 18:42:25 -0000

I'd like to display the current MAC address (net_default_mac) on our
theme for PXE booting to help with troubleshooting. I can't seem to
figure out from the docs how to either target the text box by id and
set the text in the config file, or have a variable rendered as part
of the theme. Can someone provide a pointer here?

+ label {
  id = "host_mac"
  left = 0%
  top = 100%-25
  color = "white"
  align = "left"
  text = "${net_default_mac}"

Thank you.
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1

