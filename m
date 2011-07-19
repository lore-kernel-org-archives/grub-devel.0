Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qj8An-000575-5G
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2011 07:09:09 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46606)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1Qj8Ak-00056H-Db
	for grub-devel@gnu.org; Tue, 19 Jul 2011 07:09:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1Qj8Ai-00038g-Fd
	for grub-devel@gnu.org; Tue, 19 Jul 2011 07:09:05 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:41891)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1Qj8Ah-00038R-V8
	for grub-devel@gnu.org; Tue, 19 Jul 2011 07:09:04 -0400
Received: by iyb14 with SMTP id 14so3088982iyb.0
	for <grub-devel@gnu.org>; Tue, 19 Jul 2011 04:09:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=O5NZbCg+EsWPMFEajpc0Hl99aNQwT0iG50ScVqDVZDo=;
	b=mtGAipBckuXJiqcOFQGBIv8zuqvAP+FyesUqm3gpv4AHNcvzyFPb2Bnrm+YBJl4wTO
	am8U9o4Nwdy7Z2qaDDQa33e625bNtgmyX/JXTuyKUKq3SAArc+rHmsYJ47JgRjQoHNKP
	zszYLIfw5fdM/4Zm358Z4Rg96OxSUvDCUCYsM=
Received: by 10.42.149.137 with SMTP id w9mr8477072icv.172.1311073741673;
	Tue, 19 Jul 2011 04:09:01 -0700 (PDT)
Received: from [192.168.123.185] ([124.52.26.38])
	by mx.google.com with ESMTPS id g10sm3532390ibe.12.2011.07.19.04.08.59
	(version=SSLv3 cipher=OTHER); Tue, 19 Jul 2011 04:09:00 -0700 (PDT)
Message-ID: <4E2565C3.6010901@gmail.com>
Date: Tue, 19 Jul 2011 20:08:51 +0900
From: =?UTF-8?B?6rmA66+87KSA?= <goodwin7hongyang@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.2.18) Gecko/20110617 Thunderbird/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Alternative booting method for grub2
References: <20070608040212.GA2257@ws3.vdp.com>
In-Reply-To: <20070608040212.GA2257@ws3.vdp.com>
Content-Type: multipart/alternative;
	boundary="------------070203050408020309030507"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Jul 2011 11:09:08 -0000

This is a multi-part message in MIME format.
--------------070203050408020309030507
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

If I command

grub-mkimage -d . -o core.img pc fat ntfs


The result is

Target format not specified (use the -O option).
Try `grub-mkimage --help' for more information

How can I create a kernel?

Thanks.

--------------070203050408020309030507
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <meta content="text/html; charset=UTF-8" http-equiv="Content-Type">
  </head>
  <body text="#000000" bgcolor="#ffffff">
    If I command <br>
    <span class="Apple-style-span" style="border-collapse: separate;
      color: rgb(0, 0, 0); font-family: UnDotum; font-style: normal;
      font-variant: normal; font-weight: normal; letter-spacing: normal;
      line-height: normal; orphans: 2; text-indent: 0px; text-transform:
      none; white-space: normal; widows: 2; word-spacing: 0px;
      font-size: medium;"><span class="Apple-style-span"
        style="font-family: monospace;">
        <pre>grub-mkimage -d . -o core.img pc fat ntfs

</pre>
      </span></span>The result is <span class="Apple-style-span"
      style="border-collapse: separate; color: rgb(0, 0, 0);
      font-family: UnDotum; font-style: normal; font-variant: normal;
      font-weight: normal; letter-spacing: normal; line-height: normal;
      orphans: 2; text-indent: 0px; text-transform: none; white-space:
      normal; widows: 2; word-spacing: 0px; font-size: medium;"><span
        class="Apple-style-span" style="font-family:
        Verdana,Arial,Tahoma; font-size: 12px;"><br>
        <br>
        Target format not specified (use the -O option).<span
          class="Apple-converted-space"> </span><br>
        Try `grub-mkimage --help' for more information<br>
        <br>
        How can I create a kernel?<br>
        <br>
        Thanks.</span></span>
  </body>
</html>

--------------070203050408020309030507--

