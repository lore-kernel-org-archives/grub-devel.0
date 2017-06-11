Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dKB4i-000781-Dx
	for mharc-grub-devel@gnu.org; Sun, 11 Jun 2017 18:11:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56232)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ubuntu@rossfamily.co.uk>) id 1dKB4g-00077u-Lo
	for grub-devel@gnu.org; Sun, 11 Jun 2017 18:11:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ubuntu@rossfamily.co.uk>) id 1dKB4d-0004Hb-IJ
	for grub-devel@gnu.org; Sun, 11 Jun 2017 18:11:10 -0400
Received: from mail-wr0-x236.google.com ([2a00:1450:400c:c0c::236]:36714)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ubuntu@rossfamily.co.uk>)
	id 1dKB4d-0004HR-8u
	for grub-devel@gnu.org; Sun, 11 Jun 2017 18:11:07 -0400
Received: by mail-wr0-x236.google.com with SMTP id v111so78356991wrc.3
	for <grub-devel@gnu.org>; Sun, 11 Jun 2017 15:11:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=rossfamily-co-uk.20150623.gappssmtp.com; s=20150623;
	h=sender:to:from:subject:message-id:date:user-agent:mime-version
	:content-language:content-transfer-encoding;
	bh=rLcTuTZfOXsHH2DwNp6Kt152caJVBMBb2ZqnYR4ntUw=;
	b=uKmH3ZNj0hIDo4LIs5D8mOWcHwHMt7A34CCm3xu8e+BV8zIJhSImFa3Scr2+NPuZek
	x20ufLbIbXx1Svp5/V9TKPe5y+4zKkV/YrbFLnrt/Rymp8B+wNcVLfp1UWWP4jG8jfh/
	74wqT3QXBIZB5ock2rNgbqwLoYEKHkouVMrQp1LA5vJ98e4Odm5XPRXgQwjJGmuYc8Um
	0kUrz4X7kKnBHjWBz0/MFV1Zl0lzeiV4PEp+CILZrul8owoG28AIPsxpunpPLVMvP5MG
	1UcDpocg36+dzFU9AGO3dNHsJRiX4dP3FonVL9ntC1YbU9KfkKXXVguyHnSx95WmRgFp
	fmZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:sender:to:from:subject:message-id:date
	:user-agent:mime-version:content-language:content-transfer-encoding;
	bh=rLcTuTZfOXsHH2DwNp6Kt152caJVBMBb2ZqnYR4ntUw=;
	b=qSKhduwX4sJLuAHY59uUu96uXoGOPeTbK5VylefvjFG0t06xHom+VWfErD63YHxFJq
	TSwoSd4kpOYJoB54wHlWh9hoJUfspBHQHqEzGZohDtqtx9L5KF3N04E4nDcHtj/Ilo8Y
	L9TmJb4p0kgJ5vnacEYJWSIAu/rL0Q5iQ5eXeAE3mh6emDahUT+3Ra8jr8QmjsgPfV3v
	JM9VrKPdNB8S6G8pBuxZtQS/SQ7oiaVgqjQlI3+V43s/GEw668m0vSgT+EamU1c0B9we
	/H6PF6gMnaXyq3vx6xdm/TaML93RGRnf1/87if6vQYlwVVz/jYyN4j7Po2ozga9PcE39
	ofBg==
X-Gm-Message-State: AODbwcA/l7j3F2+lMKRqyBiGD3mXRqaJtXxP7cU0S8iWzj+80C2ZZbDK
	qRTFAq8yuLp1mTWvOJqbbw==
X-Received: by 10.223.177.213 with SMTP id r21mr4759268wra.121.1497219064398; 
	Sun, 11 Jun 2017 15:11:04 -0700 (PDT)
Received: from [192.168.1.57] (host-92-20-203-228.as13285.net. [92.20.203.228])
	by smtp.googlemail.com with ESMTPSA id
	g3sm16892445wrd.11.2017.06.11.15.11.03 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 11 Jun 2017 15:11:03 -0700 (PDT)
Sender: Andrew Ross <andrew@rossfamily.co.uk>
To: grub-devel@gnu.org
From: Andrew Ross <ubuntu@rossfamily.co.uk>
Subject: Writing support for Yubikey in Grub?
Message-ID: <bda43bbe-873c-56d1-e01a-e099f2f87dea@rossfamily.co.uk>
Date: Sun, 11 Jun 2017 23:11:02 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.1.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::236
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
X-List-Received-Date: Sun, 11 Jun 2017 22:11:11 -0000

I'm contemplating an attempt at writing a module to enable use of the 
challenge-response feature of the Yubikey to provide part of the 
passphrase for a luks partition, using grub to do the initial 
decryption. I'm after some advice on whether this is going to be 
impossible or not.

The device is a USB token, and appears with a few different device 
descriptors. The one I'll need is the HID one:

     Interface Descriptor:
       bLength                 9
       bDescriptorType         4
       bInterfaceNumber        1
       bAlternateSetting       0
       bNumEndpoints           2
       bInterfaceClass         3 Human Interface Device
       bInterfaceSubClass      0 No Subclass
       bInterfaceProtocol      0 None
       iInterface              0
         HID Device Descriptor:
           bLength                 9
           bDescriptorType        33
           bcdHID               1.10
           bCountryCode            0 Not supported
           bNumDescriptors         1
           bDescriptorType        34 Report
           wDescriptorLength      34

In the libusb version of the code, the main API calls that are used 
(along with the ones to find the devices, etc) are:
usb_claim_interface
usb_control_msg
usb_release_interface

Obviously I'll need to replace these with some code just using grub2 
apis. It looks like the usb_keyboard module might already have some 
support for HID devices. And grub_usb_control_msg looks like the 
equivalent to usb_control_msg.

So, do you think this is realistic? I'll start by trying to expose the 
challenge-response as a function before worrying about using it for the 
actual crypt.

Also, any tips on debugging this without endless rebooting gratefully 
received.

Thanks,
Andy


