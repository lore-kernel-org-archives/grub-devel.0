Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e3TMp-00047B-KF
	for mharc-grub-devel@gnu.org; Sat, 14 Oct 2017 16:49:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50411)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lawmanukdc@gmail.com>) id 1e3Qix-0008F5-Ve
	for grub-devel@gnu.org; Sat, 14 Oct 2017 13:59:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lawmanukdc@gmail.com>) id 1e3Qiu-00067P-Ti
	for grub-devel@gnu.org; Sat, 14 Oct 2017 13:59:48 -0400
Received: from mail-wr0-x236.google.com ([2a00:1450:400c:c0c::236]:43668)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <lawmanukdc@gmail.com>)
	id 1e3Qiu-00066S-Ma
	for grub-devel@gnu.org; Sat, 14 Oct 2017 13:59:44 -0400
Received: by mail-wr0-x236.google.com with SMTP id p46so2893372wrb.0
	for <grub-devel@gnu.org>; Sat, 14 Oct 2017 10:59:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:disposition-notification-to:date
	:user-agent:mime-version:content-language:content-transfer-encoding;
	bh=OSOMxFPW8UTw0jsoXYU1wgKOMCNpqZmywcrkh7IcMX0=;
	b=JLgVnCeDHxJLghWwAa1+Nf/FshuKqfSqFJeP1idzrSj33vp6WAUWDa3TC8eP4/Kpnt
	jkeNYVwrCaY0UrBVH24khtWfQcmIDMv20WwmBWGpzj8sIT1jHpkPUC10dFySvMssP3wp
	hY7lV6FmlPAOwYP+LboMQBM1YoOJDk4JjQHA68to5yWPVAzt2gdbRkBn8g/Dcnn/YzyB
	lk2fS75EngTsr0GkUMXjlAaby8bsbu7+wE5KIJMPSfE9qbBw+9j7wLTHFzIHnJyhPh68
	sarfKSvmC2UEb2TZy2/1fh6bQh/w0v1TUfzKOGS7J6sAfQ2fOhfCO3qmclUTsL1Qtuax
	rPoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id
	:disposition-notification-to:date:user-agent:mime-version
	:content-language:content-transfer-encoding;
	bh=OSOMxFPW8UTw0jsoXYU1wgKOMCNpqZmywcrkh7IcMX0=;
	b=uVnG7YTaKUPxDuUc2QIDJqaqvKt7jPLThBgJPt0vo+x5zbkJ5+cPF73zWv0JTXP5f1
	MbvrTbhaVev29ffiF16UxCZrhLEkzsx5eqMrT6IUyKxYAMZFLsXjTUjJplRGuTPeIfgC
	ItUH3ey4ywycmnDILKV1jNc5Ir1clvFtOXioGCej46/TWAhqsxfcmdzSl8yWw9wkcA3i
	TqbP8fl+BHUmg0CJiLJd8F0989nm8esG8LkYz9nxBUut8I/Xx8RkL19vJcZUkYhirOFm
	tgO5kOIBjJ0DVFy3BcHXbtX3/Bsc8MIlRcfMUlLSQMFk9eQUfkwHljAGVXNoagY8x5KU
	gtGg==
X-Gm-Message-State: AMCzsaWsQsSsqNFLA68eXEySEKBMvK+uw+iH+whvb09/8XR03N+quV7V
	Jpn9lFjDKsfIdJjXKLAUm9iMvCuX
X-Google-Smtp-Source: AOwi7QBSNvuFmbXwaqPg1Wka8Ooa2eU1c6GZQ2Dbu4eEkPyfHBS5LqmR1sKJLL/mCP/hcGp6qtfSUg==
X-Received: by 10.223.135.143 with SMTP id b15mr4745095wrb.24.1508003981888;
	Sat, 14 Oct 2017 10:59:41 -0700 (PDT)
Received: from [192.168.0.89] (cpc1-finc16-2-0-cust6749.4-2.cable.virginm.net.
	[86.23.26.94])
	by smtp.gmail.com with ESMTPSA id l80sm4786331wmb.2.2017.10.14.10.59.40
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 14 Oct 2017 10:59:40 -0700 (PDT)
To: grub-devel@gnu.org
From: DC <lawmanukdc@gmail.com>
Subject: development mailing list
Message-ID: <bb8ea0ba-58be-1149-8f5b-ed5cee3d42c3@gmail.com>
Date: Sat, 14 Oct 2017 18:59:39 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
Content-Type: text/html; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::236
X-Mailman-Approved-At: Sat, 14 Oct 2017 16:49:06 -0400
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
X-List-Received-Date: Sat, 14 Oct 2017 17:59:48 -0000

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <p><font face="Helvetica, Arial, sans-serif">pls add me to the
        development mailing list, if this is the only way to have a
        forum discussion to request a feature</font></p>
    <p><font face="Helvetica, Arial, sans-serif"><br>
      </font></p>
    <p><font face="Helvetica, Arial, sans-serif">thanks</font></p>
    <p><font face="Helvetica, Arial, sans-serif"></font><br>
    </p>
  </body>
</html>

