Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jJ35G-0006LD-5K
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2020 18:40:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54108)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <cj@engelsted.org>) id 1jJ35D-0006L4-7k
 for grub-devel@gnu.org; Mon, 30 Mar 2020 18:40:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <cj@engelsted.org>) id 1jJ35C-0007BD-29
 for grub-devel@gnu.org; Mon, 30 Mar 2020 18:40:38 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236]:46493)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <cj@engelsted.org>) id 1jJ35B-0007Ad-JG
 for grub-devel@gnu.org; Mon, 30 Mar 2020 18:40:38 -0400
Received: by mail-lj1-x236.google.com with SMTP id r7so12257814ljg.13
 for <grub-devel@gnu.org>; Mon, 30 Mar 2020 15:40:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=engelsted.org; s=google;
 h=mime-version:from:date:message-id:subject:to;
 bh=XF2dOUkDGNf8qrk9hfc+7jeFWXxgRNl6DNwu71L1sVM=;
 b=T8yyVvnFU85UiCh9/VCEJrYeoBO7y9w2w2NvOcEmmUa7eIZwMsjMNGZjUyWN2RlXPr
 qmG0of8qMLDbG2nO7lPay6jO5NgwuOUVBfpVs8Rc/Kjjq59/AA4iA62Jzv/Zcez3mSWn
 MsG1zDnf6r2Hv94/Ta5Aelyhse4OttU16g+o8pKSZ9VYpvh4F3UCcwnbZwbwgXbWcJvh
 KAVPu9v3OYhxHToroTSm+g5vgj2IYIhs7aAKuwvOHy32uIgi+fBSgoOuF2ySXRk3KN2K
 Z8GvIzhssvmToPOK9K1AquCpENBC57H1HRgDy5aWb4T3ZlVrHB/T62gJ+Orbq73wnFxH
 CFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=XF2dOUkDGNf8qrk9hfc+7jeFWXxgRNl6DNwu71L1sVM=;
 b=S50VPESsgNzEupEtlE33DYTmu65Dsl/pw/vCf5GxU7zmTMGL84VZ838qaNExOjHZRJ
 vhJtdZSvM8L6+59Hn5WS2CuYOT8vOn12U59l928J202Me0Zn8AGbLkec08uXK952eKqM
 jwj2O/ajBM76y9CntgEsHDiPyBZLE2dPUabqyHfejot+cdLjUYlds+bhBlorwlrKEBCN
 +h7JClfI0WZp4Oytnx6UYjvB8Q9GN41Iq3WVdrpJ+JptOXTqm45/23c8+huaZ08HAlsa
 7pQoGK3FUGIHKxh8pOJdZ7iJR/FH8OYuEEljCTnmfqzq6LXUZSAeFTgFUcXjZClQBIZ0
 B1Ig==
X-Gm-Message-State: AGi0PuZwQ+QX1sjAW/NIXbwjxPhQNth8LeCXCCPyElfqiyqMCIFxmHPo
 B/5Bkqud5FMt5ItwE1KOA2BH+QZaYDrwP3tCkD8ql+0h
X-Google-Smtp-Source: APiQypIvJFYvXnE87LfdQmMyz4atCS/FBTaxMuyH7pGfOoHaUuh0mGWmThLIci7c3Pq4Xc7KQ/YyZ21/OpOO6rj1OP4=
X-Received: by 2002:a2e:81cf:: with SMTP id s15mr8483969ljg.87.1585608034955; 
 Mon, 30 Mar 2020 15:40:34 -0700 (PDT)
MIME-Version: 1.0
From: =?UTF-8?Q?Christian_E=2E_J=C3=B8rgensen?= <cj+grub-devel@engelsted.org>
Date: Tue, 31 Mar 2020 00:40:23 +0200
Message-ID: <CADjYd4xo+7KycN4EpeW0xwFTiNc1ha=Ydih86F-RYv-N3r5Agg@mail.gmail.com>
Subject: NVMe support
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::236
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
X-List-Received-Date: Mon, 30 Mar 2020 22:40:40 -0000

Am I correct in assuming that GRUB relies on something like a BIOS for
support of NVMe devices? I'm running coreboot with GRUB as the payload
(on amd64 hardware) and GRUB does not seem to detect my NVMe device.

If I use SeaBIOS instead of GRUB as the coreboot payload, then SeaBIOS
detects the NVMe device without issue.


Christian

