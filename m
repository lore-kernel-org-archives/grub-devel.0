Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qLVRS-000741-3O
	for mharc-grub-devel@gnu.org; Mon, 17 Jul 2023 17:07:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qLVRP-00073q-U5
 for grub-devel@gnu.org; Mon, 17 Jul 2023 17:07:35 -0400
Received: from mail-vs1-xe32.google.com ([2607:f8b0:4864:20::e32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qLVR9-0002fR-O6
 for grub-devel@gnu.org; Mon, 17 Jul 2023 17:07:35 -0400
Received: by mail-vs1-xe32.google.com with SMTP id
 ada2fe7eead31-444f9c0b2a4so1510332137.1
 for <grub-devel@gnu.org>; Mon, 17 Jul 2023 14:07:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1689628036;
 x=1692220036; 
 h=content-transfer-encoding:mime-version:reply-to:message-id:subject
 :to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=uE3BzBFugtyuJUOTbr3Ib7MQw6GUUVUhZUY7aO11A2Y=;
 b=eWY+sOF2y8xPa1tPzsBXZ5dd50GBj7HUYrQ++44sj9K5neZ393emgHlQHzT/jnmLVG
 3dFQjPSq4LgJMjzT//n2WV5qEdv3/kusnbbI6QHJ9CcJBGG896nQFyNy8iw3ADlmdWI7
 fZjn11CYdql2cip22sTMqt+F6ZWR1Y5PUbPddK59cPswynzxRxr9Wgi+sNR2kKlhHR1g
 3V3GgiBZn+L+X2oilaqskoQv3kQFYVvp8zP31LJFw04Mz/xxJbQavGeGg9pN8o7cE9NJ
 YKXzx+WzKxbVfzpHEcmhYod/OLaKv7+W2PqBnJZUyqdKxS/04ELWl04JyYyfqym8uFsS
 6dTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689628036; x=1692220036;
 h=content-transfer-encoding:mime-version:reply-to:message-id:subject
 :to:from:date:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=uE3BzBFugtyuJUOTbr3Ib7MQw6GUUVUhZUY7aO11A2Y=;
 b=XsIl8VoYTeKp8KjJ7Ygh7uUdKvnxIHvkPhiHAptEvaMyT3zEf9gKSh5LzxvgQI6uDV
 T+jCgks54tevlZwnggeOVIZmIGmnvh1eY78JLpUVAz49lc0sOlpIT2gmUgc3KLaYoi8g
 zcXjyNP/JDS+GMCg0BINKSVIi0xVq+/GI/Btg+7y6RF+uU4AnT4nWfvPwwo9zJWgLtie
 8LHwp3DUwOVTt3ncI8aREdyCIEHUpo2iBhbMLniw2E16RFp3/7emduVtsCwtPzjxvyrH
 X4cTupllfmSxXs6EvqRUWAYwd7onajSxwRe65tyr4LBlRr9jne+QC04G8tsw2HSNcEtn
 +cMw==
X-Gm-Message-State: ABy/qLaq3DnJPuCtp1JA+HBGfSG4vrbutcRXEyg4+im0C24aSL8330LQ
 InBlE8cEOSvjh3KMagFH0JkMSthsTah2VNyIBzm8GA==
X-Google-Smtp-Source: APBJJlE4OR+s2j18gIGLrU4gHoOvTF8YxpD9Zx7Sfm8c1t8bbNd5zOVjnzSJSIPYBGtcDjKsSjiLOA==
X-Received: by 2002:a05:6102:451:b0:445:c39:4d84 with SMTP id
 e17-20020a056102045100b004450c394d84mr5506856vsq.1.1689628036458; 
 Mon, 17 Jul 2023 14:07:16 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 b14-20020a0cc98e000000b00636064e3d2bsm176404qvk.106.2023.07.17.14.07.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jul 2023 14:07:16 -0700 (PDT)
Date: Mon, 17 Jul 2023 16:07:09 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: backtrace command broken on x86_64-efi in QEMU
Message-ID: <20230717160709.768f2396@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e32;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe32.google.com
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
X-List-Received-Date: Mon, 17 Jul 2023 21:07:36 -0000

I haven't run this on real hardware, but I would guess it would exhibit
the same behavior. Here's the output I get:

grub> insmod backtrace
grub> backtrace
0x41: 0x0 (0x0,0x0,0x0)
Invalid stack frame at 0x41 (0xc00002)

Glenn

