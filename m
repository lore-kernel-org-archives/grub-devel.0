Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jjlMj-00060K-Ln
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2020 11:13:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jjlMh-0005yt-Vy
 for grub-devel@gnu.org; Fri, 12 Jun 2020 11:13:08 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a]:46477)
 by eggs.gnu.org with esmtps (TLS1.3:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jjlMf-00061K-Gm
 for grub-devel@gnu.org; Fri, 12 Jun 2020 11:13:06 -0400
Received: by mail-ej1-x62a.google.com with SMTP id p20so10410461ejd.13
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 08:12:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=qkknz0Acmyi7YstmgZNwMV8zf4w9BeZz/CopTz58VOQ=;
 b=iN/OAzQ3M/RlPvb18CgFdKzJoXMbZ0LNx1/lLBBBHuXGXRIsmZ5xw+oSgN+XFtEk+p
 rMCdwTMBfvzZeV04IIw/UambPKWZUKSVHcMXD5vQ5jswm549vCko/zKEsAWKsnsIjF0M
 fgiHJHL7A48f73FlIXaebFaRLZ/pyzV9FWeFX4czb7VReKwVegaH/CPbDPLJ4017q/mI
 iQzqukp7BKioulbQltUrzR/DcHkvFnnCLAsQXhUvDOdBoGQvWf/E40jkp1jyEI1lwHTq
 TsVE23bQYEuLhi/UHij7hf6d/3Ujjg6PakbJn3R5LJRWTZUBBNZbGxooLfnPx+MaPFrb
 2qOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=qkknz0Acmyi7YstmgZNwMV8zf4w9BeZz/CopTz58VOQ=;
 b=ikJTL4z5sz5y+N8P8wwyf7JgQIUs53p7EEGGSZdZS6JuNJn82ymQxPtp41KNV+7nOu
 mNp0PnRAHIp+3Aj9fWojdm0RQSFVrvhljblMOoxChCNmijTj06bWDVNJj+nX71MWMyLh
 SWR8gW3+ocvy0i2TV/NhNq6WQpDnSIQxkUZepW/e0cDeZJ21Sjac/EDvac+UAMYcHJR8
 g9MoKLB9VjAyGfYv7RPEZN//H0JQe6J8JOAxmWpsGnVS07xWy6jm26L4SZlhcNNFxCwS
 Jn1bZXm5ihN7lhVsgDeC4x7gEiPIAOLDytMsDPbKvIxw/yuEEHC++te5HE+CjrkjhgzB
 PJVg==
X-Gm-Message-State: AOAM532QikNQrXJTh9NLAARYXYeCPUgCJpNxmhl4HO01rl63UiB8pbsU
 wD0Mb4CAHSjqvOzR5+FToocanlVk01/cPJV0EX2C1RvX
X-Google-Smtp-Source: ABdhPJw2iJjEhQotPJy7FsJ7RsAaTY0c5jgONQ++TWR9/0juNiFvPxI5SRXfXwNjFxHfAhknhqUbXUpFJzQKcGuN+LM=
X-Received: by 2002:a17:906:33ce:: with SMTP id
 w14mr1129559eja.35.1591974776336; 
 Fri, 12 Jun 2020 08:12:56 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 12 Jun 2020 17:12:42 +0200
Message-ID: <CAEaD8JN9uwLXd0aogeDJNVDMy1W7zeNdX7m+qAoaRyJAKtBxRA@mail.gmail.com>
Subject: [PATCH 0/3] cmdline fixes for acpi_osi
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62a.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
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
X-List-Received-Date: Fri, 12 Jun 2020 15:13:08 -0000

This patch series introduces an escaping of spaces that is compatible
with linux parameter parsing. Also it adds some needed tests for this
part of code

-- 
Regards
Vladimir 'phcoder' Serbinenko

