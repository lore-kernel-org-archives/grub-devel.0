Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gqJKA-0005oI-Fn
	for mharc-grub-devel@gnu.org; Sun, 03 Feb 2019 10:04:46 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41714)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alkisg@gmail.com>) id 1gqJK8-0005o8-8P
	for grub-devel@gnu.org; Sun, 03 Feb 2019 10:04:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alkisg@gmail.com>) id 1gqJK3-0008Bw-R7
	for grub-devel@gnu.org; Sun, 03 Feb 2019 10:04:42 -0500
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:37975)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <alkisg@gmail.com>) id 1gqJK1-00086T-Da
	for grub-devel@gnu.org; Sun, 03 Feb 2019 10:04:38 -0500
Received: by mail-wm1-x342.google.com with SMTP id m22so10794730wml.3
	for <grub-devel@gnu.org>; Sun, 03 Feb 2019 07:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-language:content-transfer-encoding;
	bh=XFah/tqWNn+gMEPyrnEARuYzy00mKf8Fva6JJleX6Cc=;
	b=d9ah5v1i+5MZbfpI1071lqDUJ+sEvbxsbcEIuYU7wIQI+CjJoj3mBdP8PSqsNXf8Wk
	Gr4EqzL8/VJ1Zwjw7/UM1zl710CzYik0M4TSyXpGKaaW7DarJR6p0c2hEHPKBHmcSlXr
	ditGAlgBm0hYfVO96beEfHeJscVPqH+SCr+UL03nEacEsMWNyy06591MnMWFfxOXTi4v
	uQree8L23QJoLr77irzyrHSw0BzrHyI/ECkE2d0vwaqUBxglJFbXzwDQ4M5BNUgylTM8
	CDr3PAfYj1tSnGNfLAd0dub8uxvLid+ZI1+mdI45kapXZw5mZdOFX/qPZqgWOuvi55E0
	K1oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-language:content-transfer-encoding;
	bh=XFah/tqWNn+gMEPyrnEARuYzy00mKf8Fva6JJleX6Cc=;
	b=DrhyOnOhlPKW/cdR+JQ3c3V/KdDVHiQQpOX70IZbTxF+dJnRfQW/ov3l1t8FWcknhL
	tTOYYZUi2IHiQiwpdGpJe/jPDa9E9iYLWxxUtW/ItvHKZKDL2fmXIGmDbZr/1fjGcRHq
	fyquVOpqnolEZ0Wgbjvw0iH58ZqFB0DjQC7PBLCIyfgZuRC/MkdlmQ6QP6Z4Cjy9ekh3
	osdRuHK0baXtKSlOgSIBUFc5PR16qr/DWvGnIAGzetx5WJy1iaTg1K4ArGJfc6CjeBJJ
	JJhvFc5qEpuASn4OsX0wTLvrEAIGlzeDE2F5GGbhT6JAoNB2SioVkL197CcoklhfN3Od
	uM8A==
X-Gm-Message-State: AHQUAuaNlS56cmpJt9naruXRnW8mNMXXieBr7cQ1ZdUym1+2eb5Tnrez
	x4Exh9bujSloAO9A2ljL9lRpD2tD
X-Google-Smtp-Source: AHgI3IalDj1BSN62YGE5zGPKGNb+obQscNVuO1Vxi9fdlBOl9xRXdUMIA1JAYKjuR++fBBTOo839SA==
X-Received: by 2002:a1c:4955:: with SMTP id w82mr10313066wma.33.1549206266100; 
	Sun, 03 Feb 2019 07:04:26 -0800 (PST)
Received: from [10.161.254.11] (srv1-dide.ioa.sch.gr. [81.186.20.0])
	by smtp.googlemail.com with ESMTPSA id
	q12sm5135047wmf.2.2019.02.03.07.04.25 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 03 Feb 2019 07:04:25 -0800 (PST)
To: grub-devel@gnu.org
From: Alkis Georgopoulos <alkisg@gmail.com>
Subject: Re: RFC Patch [0/2] PXE Add support for proxy DHCP
Message-ID: <0291ccd6-45a3-1cbd-9f2b-bff7c8026839@gmail.com>
Date: Sun, 3 Feb 2019 17:04:24 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.4.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::342
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 03 Feb 2019 15:04:45 -0000

Sorry I just joined the list, the original thread that I reply to is:
https://lists.gnu.org/archive/html/grub-devel/2014-04/msg00091.html

Thousands of LTSP installations use proxy DHCP to netboot clients.
Unfortunately grub has a bug and tries to use the real DHCP as the TFTP 
server, instead of the proxy DHCP, and fails to fetch grub.cfg.

The proposed patch by Mroczek, Joseph T addressed this issue,
and Vladimir 'φ-coder/phcoder' Serbinenko replied that he even had a 
better one.
Why weren't they merged? Could I help with testing or something?

It'll be extremely valuable now with UEFI, and especially with secure 
boot, since shimx64.efi > grubnetx64.efi is essentially the only option 
there.

The respective commit in shim was:
https://github.com/rhboot/shim/commit/5f4fd5364109c80934b7837255ddde61f572fd69

Thanks,
Alkis Georgopoulos
LTSP developer

--
Replying to this message:

Re: RFC Patch [0/2] PXE Add support for proxy DHCP
From: 	Vladimir 'φ-coder/phcoder' Serbinenko
Subject: 	Re: RFC Patch [0/2] PXE Add support for proxy DHCP
Date: 	Sun, 20 Apr 2014 16:05:42 +0200
User-agent: 	Mozilla/5.0 (X11; Linux x86_64; rv:24.0) Gecko/20100101 
Icedove/24.4.0

On 19.04.2014 02:26, Mroczek, Joseph T wrote:
 > Hello:
 >
 > Currently, grub does not support getting boot server information from 
a proxy
 > DHCP server. This patch set adds this support for EFI. If the 
approach is
 > good, I will go back and create a i386-pc patch as well.
 >
 > It works by combining the contents from the two DHCP packets into a 
single
 > source. This seems simpler and cleaner than updating all the DHCP 
code to
 > work with multiple packets and juggling precedence across all the 
options.
 >
 > Any help in getting this support into grub would be greatly appreciated.
 >
We have patch for similar problem for i386-pc port (attached).
The main problem with it is that it wasn't tested. If you can confirm
that it works for EFI as well (after adaptations from your patch), we
could commit pxe2.diff and necessarry adaptations on top of it.
 > ~joe

