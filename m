Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnYGD-0002DF-Cb
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 13:30:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36300)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VnYG5-0002CC-BO
	for grub-devel@gnu.org; Mon, 02 Dec 2013 13:30:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VnYFz-0004Z6-8r
	for grub-devel@gnu.org; Mon, 02 Dec 2013 13:30:13 -0500
Received: from mail-wi0-f171.google.com ([209.85.212.171]:61811)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VnYFz-0004YR-3j
	for grub-devel@gnu.org; Mon, 02 Dec 2013 13:30:07 -0500
Received: by mail-wi0-f171.google.com with SMTP id ca18so5294678wib.4
	for <grub-devel@gnu.org>; Mon, 02 Dec 2013 10:30:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-disposition:user-agent;
	bh=3iKwNndBA4AG9o21rNTWyVmLhACNosguZPh9NDJhwH8=;
	b=frH8fCuCDx+pcBvpGX7pm7IHgHHZ8/Nocsp8fJJsayFBvXnqRIr7qmJ7HLs/BZ0GUe
	TaJr6A46B8MO46O+o/NAZPHbXIHU2a1kGuNE7tB2hwWGCCfePgz+gvi6sACoNBiITlHA
	6JvnnIrc9Dzo3kd0vEpCkUYXI5MUH4Bnk3vo2HsiEIEOVCIYSdL1AuUKC9OjwQgOSR89
	j1/fEU6aMXCr6IaVz5ytnaEG46HFhoT7iXvAR4UOvE7uv3AgJbeqoWH+LoF3xbdaDBpk
	XLn6xr2637AW8w4HegKur9mjxfae5FLMyw0QUGW51QAFuamXqh1xuJl7PPiVhnG6tX5V
	qW4A==
X-Gm-Message-State: ALoCoQm1ongQP4iMe9jD6Rw9ehH6p6/9Awcn9ZGJglXxKb/3eCk1ARkyhk6x7PbEvzUzEQ0GCLWX
X-Received: by 10.194.216.225 with SMTP id ot1mr2447033wjc.80.1386009006172;
	Mon, 02 Dec 2013 10:30:06 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id
	pi6sm125172465wic.3.2013.12.02.10.30.04 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 02 Dec 2013 10:30:05 -0800 (PST)
Date: Mon, 2 Dec 2013 19:30:20 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Subject: d74b9a1 breaks ARM build (gcc 4.6)
Message-ID: <20131202183020.GM24997@rocoto.smurfnet.nu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.171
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
X-List-Received-Date: Mon, 02 Dec 2013 18:30:19 -0000

Commit d74b9a1, "Ensure that -mno-unaligned-access or some equivalent
option is used.", breaks the configure step on my Debian Jessie, with
a default 4.6.4 toolchain:
"configure: error: couldnt instruct compiler not to use unaligned access"

Where -mno-unalignes-access is not supported by gcc, it does not
generate unaligned instructions. Was this inserted for llvm? If so, what
was the fault this was fixing?

/
    Leif

