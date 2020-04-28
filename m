Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jTQqg-0002Pj-7T
	for mharc-grub-devel@gnu.org; Tue, 28 Apr 2020 10:04:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39570)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <74cmonty@gmail.com>) id 1jTQqY-0000Rd-7s
 for grub-devel@gnu.org; Tue, 28 Apr 2020 10:04:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <74cmonty@gmail.com>) id 1jTQmD-0007m9-Q9
 for grub-devel@gnu.org; Tue, 28 Apr 2020 10:04:09 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436]:40332)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <74cmonty@gmail.com>)
 id 1jTQmD-0007TW-Aj
 for grub-devel@gnu.org; Tue, 28 Apr 2020 09:59:57 -0400
Received: by mail-wr1-x436.google.com with SMTP id k13so24805251wrw.7
 for <grub-devel@gnu.org>; Tue, 28 Apr 2020 06:59:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=to:from:subject:autocrypt:message-id:date:user-agent:mime-version;
 bh=SaPCl5kjJb/deUhhqzBSVZONPW1gJAeQHLrsTYp7X64=;
 b=BhQkVgwYnwIytRgtrFbMH4OjEF2muSn4oMIkR0QdrQ1Mqc/BIDHw1GisPtQDcmtbJd
 KP+QNtIhnU9UlhzQhFYAJ8VbY/gnPa5ojoaXPzjnFc1ur+9FaKiqISe5LQFCLO/zwIKV
 3c6pcvsfdvECNe85OopX5Te3ZKHA1m9ly7l1cQNwcIXAVzVX7KWJB26QCGJcCTc4ao3M
 v30Lw9FnVcQCEYHIIWLLdhiZYTrCjRQn3MO+Mh6P1QRhCvcmD6lwpJ+ElT3BilDA9SQm
 UVfbgjOG/yCxglZLFo2nCxxyVJY943H6yg1M4pz/epKPs0ergE6iO7gXUhAcmZyRBROS
 Eh4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:to:from:subject:autocrypt:message-id:date
 :user-agent:mime-version;
 bh=SaPCl5kjJb/deUhhqzBSVZONPW1gJAeQHLrsTYp7X64=;
 b=WSrbhB8ldKLwxJBYr3iFVP+ST0++b7hqH2XOQiml3tSCp8evSGMA/LqVkyYlvIRAbW
 k9LVK8hR6yqvVewvVBii9A6dJML/ymwrAbMDmgf/iTNS8BRNwesn+Elqpr0ZBfg0rLyr
 vDhnr5Ky6Fz+UYmD5brHuCxF+txSP6cl+uA6eRBPtwwLuJpx0rGHjmHOZla1heideTkA
 W6uKU4u/GdtOGDgKk2GUZ6LCTdEWca3xXpyVInWlo7egZMI0EhRFtlocuMxSggWwSC5n
 6wpZLbxI3mSoXGHQafh50w+8IkMeKZhIcdiA7nwAINSEnH/eic5amOyS+yiPoP2+1isW
 BDag==
X-Gm-Message-State: AGi0PubrKtF1ORd6LKofdEP4Q+4Mg/He8blOEQKDK/Gs2pdXzBOdxjQ9
 ymlNC/5e2ThHW94xcEa2Yfi2/orsNKg=
X-Google-Smtp-Source: APiQypJJlllBT/c36o9mRxjpL1LHFZT4WT9zCL4iLyqJ6OGYCfcFkQfXCimmKKdsE/5G2W38nbgIUA==
X-Received: by 2002:adf:a15d:: with SMTP id r29mr31388540wrr.134.1588082394687; 
 Tue, 28 Apr 2020 06:59:54 -0700 (PDT)
Received: from [10.177.86.156] ([193.16.224.12])
 by smtp.gmail.com with ESMTPSA id c20sm3619193wmd.36.2020.04.28.06.59.53
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 28 Apr 2020 06:59:54 -0700 (PDT)
To: grub-devel@gnu.org
From: Thomas <74cmonty@gmail.com>
Subject: Feature request: Boot default subvolume in BTRFS
Autocrypt: addr=74cmonty@gmail.com; keydata=
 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
Message-ID: <1518beea-7f51-fa2c-0da9-9e58c31724d5@gmail.com>
Date: Tue, 28 Apr 2020 15:59:53 +0200
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary="------------85202A6AEA628F21291078C4"
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=74cmonty@gmail.com; helo=mail-wr1-x436.google.com
X-detected-operating-system: by eggs.gnu.org: Error: [-] PROGRAM ABORT :
 Malformed IPv6 address (bad octet value).
 Location : parse_addr6(), p0f-client.c:67
X-Received-From: 2a00:1450:4864:20::436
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
X-List-Received-Date: Tue, 28 Apr 2020 14:04:31 -0000

This is a multi-part message in MIME format.
--------------85202A6AEA628F21291078C4
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello,

this is the description of my feature request:
Grub is booting the default subvolume in BTRFS w/o any manual
modification in Grub configuration.

Current situation:
Booting a snapshot created with Snapper
<https://wiki.archlinux.org/index.php/Snapper> is not possible w/o
modifying the Grub entries.
This is related to the Snapper functionality that creates a ro snapshot
that must be booted and then creates another rw snapshot of the
currently booted ro snapshot. Then Grub configuration must be recreated
to reflect the newly created rw snapshot.

Available solution:
In OpenSuse Grub is always booting the default snapshot and hereby Grub
configuration must not be adjusted.
To my understanding OpenSuse uses a patched Grub.

Regards
Thomas

--------------85202A6AEA628F21291078C4
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: 8bit

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body>
    Hello,<br>
    <br>
    this is the description of my feature request:<br>
    Grub is booting the default subvolume in BTRFS w/o any manual
    modification in Grub configuration.<br>
    <br>
    Current situation:<br>
    Booting a snapshot created with <a moz-do-not-send="true"
      href="https://wiki.archlinux.org/index.php/Snapper">Snapper</a> is
    not possible w/o modifying the Grub entries.<br>
    This is related to the Snapper functionality that creates a ro
    snapshot that must be booted and then creates another rw snapshot of
    the currently booted ro snapshot. Then Grub configuration must be
    recreated to reflect the newly created rw snapshot.<br>
    <br>
    Available solution:<br>
    In OpenSuse Grub is always booting the default snapshot and hereby
    Grub configuration must not be adjusted.<br>
    To my understanding OpenSuse uses a patched Grub.<br>
    <br>
    Regards<br>
    Thomas<br>
  </body>
</html>

--------------85202A6AEA628F21291078C4--

