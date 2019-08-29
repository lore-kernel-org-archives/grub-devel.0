Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1i3RAb-0006ly-9L
	for mharc-grub-devel@gnu.org; Thu, 29 Aug 2019 16:37:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38204)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <bj@wjblack.com>) id 1i3RAX-0006lr-7Y
 for grub-devel@gnu.org; Thu, 29 Aug 2019 16:37:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <bj@wjblack.com>) id 1i3RAV-0003pM-A7
 for grub-devel@gnu.org; Thu, 29 Aug 2019 16:37:20 -0400
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629]:41066)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <bj@wjblack.com>) id 1i3RAU-0003lx-Vv
 for grub-devel@gnu.org; Thu, 29 Aug 2019 16:37:19 -0400
Received: by mail-pl1-x629.google.com with SMTP id m9so2126759pls.8
 for <grub-devel@gnu.org>; Thu, 29 Aug 2019 13:37:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wjblack-com.20150623.gappssmtp.com; s=20150623;
 h=to:from:subject:message-id:date:user-agent:mime-version
 :content-transfer-encoding:content-language;
 bh=aeeUEeTL9XKUFXxg8XqZsA6dEVNpMPJnc5GZSvOHuow=;
 b=2PmQxPukpexhcxVR7r46v0PlAZfnpYfLrlkjHXJHcjX2vzcXQQ/u8I/5uq21LBohQd
 sQ6NFvwPXPTkEzDHWfwwSPN5+0ofbMCbYvHakOzOmxMNLelS8K9VPr+Xe69quA+W/kgD
 xighKanMOP7UFyVWtyg9sZofglLYcmO0SVcYS1vdJ7EpfbFn2Upj0O+SvJjYAuRfCKW+
 s1lH7md9LjuijWPNyL6fEwTFxIUQmUidanjZkvdJ+Dyx8N/OiYfg75tl+sLfOtBIxZAJ
 ZB5HuQG/fhOuadMfbR4HMSmazXFkjW/VzmDsE0ytDogtDOzT2yFpuhVDCRhWMrihf/uo
 RUFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:to:from:subject:message-id:date:user-agent
 :mime-version:content-transfer-encoding:content-language;
 bh=aeeUEeTL9XKUFXxg8XqZsA6dEVNpMPJnc5GZSvOHuow=;
 b=Gb7cVKlE3FYz2AQ/IqkvAL1B6z7RBTyMNk7pIGVfb9rp+lFD3qO3z8tntlAkz9izom
 XrBetF5Tr9hHI0CbSwJED+QGTdasGdWJd7Tbq2gvQY80qBb7+gyY40Ikk7B2k8OGRJVi
 1DEh1dPlN8sQc21VSj7vDvt0A4EChPqoazv/To51aIXHqRaNO58Qu4Vs7g2MexV9w6cY
 s0wA/Gh6AZT8YQ7ogn5AxLaNbwuDoIoFrYt2mqq69opZ9bhBxwHucXBqZuB5jKK5BdvY
 0CexZC9FMdJlpjhPDV+/n/5oIzWXXKem5beRS28Q2ioAvyeF00VBKRMt1r2952PKt9+v
 rk5g==
X-Gm-Message-State: APjAAAV0oOGPj31qvEeba1LvZ3DAGgsKaanFzma3FjyAmfqGxx8ICvSB
 d8LAb6YSo+jJIAT5BrHR6X+zFmb0YlV7TQ==
X-Google-Smtp-Source: APXvYqzUV6bpd/K3g0idGLo8zZcNSvKV4MVFX77ajwivaLkg/8GmiRDn8AtFj2zjE4bTwyvdrdDaCw==
X-Received: by 2002:a17:902:bc4c:: with SMTP id
 t12mr11666731plz.90.1567111036148; 
 Thu, 29 Aug 2019 13:37:16 -0700 (PDT)
Received: from [192.168.1.131] (47-33-160-83.dhcp.mdfd.or.charter.com.
 [47.33.160.83])
 by smtp.gmail.com with ESMTPSA id 185sm4066188pfa.170.2019.08.29.13.37.15
 for <grub-devel@gnu.org>
 (version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 29 Aug 2019 13:37:15 -0700 (PDT)
To: grub-devel@gnu.org
From: BJ Black <bj@wjblack.com>
Subject: GRUB Legacy Bugfix for Misbehaving/Broken RTC
Message-ID: <88d042f8-2f55-6089-f1a6-f654e336e943@wjblack.com>
Date: Thu, 29 Aug 2019 13:37:14 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
 Thunderbird/52.2.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::629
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
X-List-Received-Date: Thu, 29 Aug 2019 20:37:23 -0000

Hi all!

I recently experienced a problem on a fleet of CentOS 6 boxes with GRUB
0.97 that had a dodgy CMOS battery and the RTC was broken.  In this
circumstance, the timeout on the GRUB menu never moved because GRUB
didn't think any time had passed...  So I wrote a fix that monitors both
the 18.2Hz PIT (via currticks()) and the RTC (via getrtsecs()) and falls
back to PIT if it seems like the RTC is being naughty...

(and no, fixing the CMOS batteries isn't an option here, nor is
replacing the motherboards, nor is upgrading to GRUB2 :-/ )

That said, I'd like to contribute that back, but since legacy is no
more, I'm not sure where that patch should go.  Obviously I can hang on
to the patch personally, but if there's someone still maintaining legacy
(for even a very casual definition of "maintaining"), I'd love to
contribute my little fix.  Thought I'd start here before going to the
centos folks (though obviously that's an option as well).

Thanks!

--bj


