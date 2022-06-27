Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o5lA1-0003Sx-9E
	for mharc-grub-devel@gnu.org; Mon, 27 Jun 2022 05:36:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57326)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1o5l9z-0003Sh-LF
 for grub-devel@gnu.org; Mon, 27 Jun 2022 05:35:59 -0400
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f]:46814)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1o5l9x-0004Yh-C4
 for grub-devel@gnu.org; Mon, 27 Jun 2022 05:35:59 -0400
Received: by mail-pg1-x52f.google.com with SMTP id x8so3984321pgj.13
 for <grub-devel@gnu.org>; Mon, 27 Jun 2022 02:35:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=/omTb7FVwzJK7SR1BYTdFkUT4lXDUKGHPWK0o9j+6/8=;
 b=aYnImpjon9/jTvmCadiSwmTLuLDnPa4pBNBmLS/voMiXzwpW4knYA2ooHyIGdogSat
 F+8Op5Dcc1jgOO62xlxWUtd/A13ZE0zTNU/lWIW9/A7CZp4f9dpsHqJLhasVG8AeE6QP
 YiqL7hm3k0eazi88flRPr+BodsSmn3L8rNYUgE6HRFAadytmnxowVf32ivf7ATYojZRx
 I34F3zZD+xUyrYL8Cf2BwP6gCJHTphmLJuXKWnNNVq5odKXZ3enNOusw/0hEirkaA/AT
 dqKN/Gtf5RJqmztzbe/gidJjLJEwcjKKtl6iCCR0sn8n0pxyRr04vE7lo2WThCYjE5CC
 IxsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=/omTb7FVwzJK7SR1BYTdFkUT4lXDUKGHPWK0o9j+6/8=;
 b=tvS7PoiU7iNvOxutvUhHGX1H3GtmqnwJEK8JPOJVP3eRg9LlwcTKAVNFk6tP4O2LJA
 AvBq1HP5VesYvbMMk7U+P9PJ8VjT8SRD0mr1MnYorT4adN66RQWvMmQfB+MyKjPd6g+E
 5PPsNB+Mn2sVWH9d+SXqYXdLZhHJ3nxkVV9FrmY3m3ca6FiQkhPhl3ypW62UbxC6PcGg
 rT3424CTZRIgVzoydV6jUZOw2TNrNDTcvWCHv2L0u9XTTE0OE8gz3HLdUtz3BO6ucS4L
 wviVQ+3ys+eLKDJuF553LEdJ3A5qME02h2OHTGBlO+SR/E8oJAToIC+MZjMX6QNa3Xat
 3lPg==
X-Gm-Message-State: AJIora8DmI94y/HPq1XqKPOx6y37AF1/ADDLd84wMUePNXhbIqevtZ6U
 BfaaUc4JQm5YlYEwZ+xmmVIMihl9Dy0=
X-Google-Smtp-Source: AGRyM1vivZusFhtS0C7pQTSuhRAeGYrCztgM0u0msc+ZK/G//8T17CkrqKNyAwyk20uV/C0reyc+NA==
X-Received: by 2002:a05:6a00:17a8:b0:525:537a:b0df with SMTP id
 s40-20020a056a0017a800b00525537ab0dfmr13908293pfg.71.1656322555647; 
 Mon, 27 Jun 2022 02:35:55 -0700 (PDT)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 y22-20020a17090264d600b0016a0b31a8bdsm6795532pli.4.2022.06.27.02.35.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 27 Jun 2022 02:35:55 -0700 (PDT)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Cc: phcoder@gmail.com
Subject: [PATCH RESEND v3] Simple HiDPI support for GRUB2
Date: Mon, 27 Jun 2022 17:35:23 +0800
Message-Id: <20220627093525.66485-1-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pg1-x52f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 27 Jun 2022 09:36:00 -0000

Hi,

This is a resend of my [PATCH v3].

Thank you.

Best Regards,
Zhang Boyang 

===

Changes in [PATCH RESEND V3]:
Rebased to latest git head.

Changes in [PATCH V3]:
1/2: To avoid interger overflow during scaling, this patch intruduces GRUB_FONT_MAX_DIMENSION and GRUB_FONT_MAX_SCALE. The font loader will now reject bad fonts and glyphs.
2/2: Make behavior configurable through a new environment variable 'gfxterm_scale'.
Link: https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00000.html

Changes in [PATCH V2]:
Now caches scaled bitmaps in each corresponding glyph. So it can be reused if same glyph is used many times.
Link: https://lists.gnu.org/archive/html/grub-devel/2022-05/msg00241.html

[PATCH V1]:
Link: https://lists.gnu.org/archive/html/grub-devel/2022-05/msg00232.html




