Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHDkn-0000FA-B9
	for mharc-grub-devel@gnu.org; Mon, 07 Feb 2022 18:49:05 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45246)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nHDkl-0000A2-2T
 for grub-devel@gnu.org; Mon, 07 Feb 2022 18:49:03 -0500
Received: from [2607:f8b0:4864:20::b34] (port=39827
 helo=mail-yb1-xb34.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nHDki-00078H-OQ
 for grub-devel@gnu.org; Mon, 07 Feb 2022 18:49:02 -0500
Received: by mail-yb1-xb34.google.com with SMTP id 124so44261410ybw.6
 for <grub-devel@gnu.org>; Mon, 07 Feb 2022 15:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20210112.gappssmtp.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=gN2Lcg92xrVeikaB/S5rDZI5b6lFB+G3LnbnQylX+GY=;
 b=Cgx5UY6kYbxwI+6McW6k9ZrGFmiknvcA3OIkCwJ4DtF8I8pM36REfdgqUI5sHAjTy+
 IJR2OUT70qIEQ7X8ZrDMbikm4g2CjPbmbZH2lhVEtsjEYRVgaZk0YckZCMO5IJhh22Nw
 3HXkTFRqfOZ4aM1+JMy5Z1l5KGoXuClSnCGfn2asqH4n1JdY7z9z00Dy0GpyF2Y3d/bJ
 LhxeCAXz58Xu/gi0BUaXwwkENOleYdphZPmRjcAH951Bn92jHtp7G0Razhelm/i+4Uxb
 d3uLsyZIcS5qwiON70mbx0HFdhQFkzK6P4j3zl8Xvi902KQoBISZNWBfJnX1SxCwTc8o
 4fVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=gN2Lcg92xrVeikaB/S5rDZI5b6lFB+G3LnbnQylX+GY=;
 b=il+EtVvvutdJgMKSsrdiKniCIyg/d/an3cZ8wYZNoRQKzwTshr4lNuogiOg8pFEvX2
 XuY7VQsCdC4VEkQQ2lK9V7v6WRlSfM3onrfJ3Cp+UOgqAlPjLz7enqNODos3P8tLi0Sp
 8ShkxRABzJu3T3JCEkruQj+Msw17/daVPJzQrVlwHt7hkWK9HNujL5mBvLBaiuNztqxX
 tBBdlbXGcV8FgdgaARBz+qOMNLRhyz7y5vrIkeXwOuQbmDgn/IEu2OrfUY/o/ViWZZzC
 m4b/a78+Zgm3i2h2lsgemNmfEmTgXuYtWXlARu10bdy4S1OpmwRDVpA+AbPs00cRBO4g
 dJpA==
X-Gm-Message-State: AOAM531D49A2qV0QzSBwFNCrw1YHzc03brY9yA7Jlt3pSbN2Bawm961B
 Liqz+x1lSId+RiE7RiVNZHxIxwpsT9UdY1g9vMtE7OCBasjVkntt
X-Google-Smtp-Source: ABdhPJzgahwjKIdKQw9waWJNbhdRhBtL4GafxXcnk+DapwM+l1u7fOFhBwGH9A9dBogped9VR31inERQOZBr8Awj3qs=
X-Received: by 2002:a25:b706:: with SMTP id t6mr2100264ybj.695.1644277739072; 
 Mon, 07 Feb 2022 15:48:59 -0800 (PST)
MIME-Version: 1.0
From: Chris Murphy <lists@colorremedies.com>
Date: Mon, 7 Feb 2022 16:48:43 -0700
Message-ID: <CAJCQCtQFFYgrNy2yO8b3qm0F0cvKsUjojhz00GwmYeCABmEkfw@mail.gmail.com>
Subject: How to boot Windows when Bitlocker enabled with key sealed in TPM
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::b34
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::b34;
 envelope-from=chris@colorremedies.com; helo=mail-yb1-xb34.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Mon, 07 Feb 2022 23:49:03 -0000

Hi,

It's increasingly common to see Windows 10 systems with full disk
encryption (BitLocker) enabled out of the box, with the encryption key
sealed in the TPM 2.0. [1][2][3]

The system uses Measured Boot to determine if boot related components
have been tampered with, and if not, the BitLocker key is unsealed by
the TPM, and the system boots normally.

The problem is that with dual boot Linux systems, typically this means
shim followed by GRUB are loaded, altering the PCR values used for
sealing the BitLocker key, and the key is not unsealed. That means the
user is left looking at a BitLocker recovery window instead of getting
a successful boot whenever they boot the GRUB menu entry, e.g.:

### BEGIN /etc/grub.d/30_os-prober ###
menuentry 'Windows Boot Manager (on /dev/nvme0n1p1)' --class windows
--class os $menuentry_id_option 'osprober-efi-DA43-2963' {
    insmod part_gpt
    insmod fat
    search --no-floppy --fs-uuid --set=root DA43-2963
    chainloader /EFI/Microsoft/Boot/bootmgfw.efi
}

One idea I've heard floated is, having GRUB alter efivars such that
BootNext is changed to do a one time boot of Windows, instead of using
chainloader. If BIOS, use chainloader as now. If UEFI, set BootNext
efi variable? This has the benefit of working even on UEFI systems
which aren't BitLocker encrypted.

Can GRUB modify efivars now? If not, what work would be needed to
enable GRUB to modify efivars? Alternatives?


[1] https://docs.microsoft.com/en-us/windows/security/information-protection/bitlocker/bitlocker-countermeasures
[2] BitLocker Encryption is enabled, by default, on computers that
support Modern Standby.
https://support.hp.com/us-en/document/c06458046
[3] I have a Lenovo Thinkpad X1 Carbon Gen 7, fairly popular hardware
but also not the newest available, it came with Windows 10
preinstalled. And Bitlocker was enabled out of the box. I wiped the
laptop clean and installed Windows 10 from ISO downloaded from
microsoft.com. Same thing, following the clean install, full disk
encryption is enabled. I did not opt-in. This likely will expand due
to the Windows 11 requirement that supporting hardware have TPM 2.0.

-- 
Chris Murphy

