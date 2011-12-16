Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RbZfh-0003iV-Nz
	for mharc-grub-devel@gnu.org; Fri, 16 Dec 2011 10:26:05 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36941)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RbZfg-0003i5-03
	for grub-devel@gnu.org; Fri, 16 Dec 2011 10:26:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RbZfa-00035Y-EM
	for grub-devel@gnu.org; Fri, 16 Dec 2011 10:26:03 -0500
Received: from mail-ee0-f41.google.com ([74.125.83.41]:51671)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RbZfa-00035L-A0
	for grub-devel@gnu.org; Fri, 16 Dec 2011 10:25:58 -0500
Received: by eekc41 with SMTP id c41so3491393eek.0
	for <grub-devel@gnu.org>; Fri, 16 Dec 2011 07:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=HIWcmbQwdBD0N4ZS4nMhcXnQ9vCDhwiKwmQZBRNstpU=;
	b=VxzWIyCWwE67mBLUgPRIAMvvTw9Vgz4s+OS0tLCXicHsH2zxPToIf2YTx9CNc8nTyi
	3ufFovbsfHs6G5AZ9Ph+aA8QbTrTiI3W+2VIqiISvDIUqNFLYjpE7Z0/umfgvywhp2p1
	PegXwy9cjJc7bPuCkMvZqZ6ay5Louy9THe78E=
Received: by 10.14.10.166 with SMTP id 38mr3383296eev.4.1324049157062;
	Fri, 16 Dec 2011 07:25:57 -0800 (PST)
Received: from debian.x201.phnet (67-234.197-178.cust.bluewin.ch.
	[178.197.234.67])
	by mx.google.com with ESMTPS id 54sm39191264eeo.10.2011.12.16.07.25.51
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 16 Dec 2011 07:25:54 -0800 (PST)
Message-ID: <4EEB62E5.2030400@gmail.com>
Date: Fri, 16 Dec 2011 16:25:25 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.24) Gecko/20111114 Icedove/3.1.16
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: New command to check NT's hibernation state
References: <mailman.207.1322931671.23776.grub-devel@gnu.org>
	<4EE2F646.1050309@gmail.com>
In-Reply-To: <4EE2F646.1050309@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Fri, 16 Dec 2011 15:26:04 -0000

On 10.12.2011 07:03, Peter Lustig wrote:
> I've followed all your recommendations (as far as possible).  Here's 
> the code again.
The empty options are still there. Your arguments for having it aren't 
command-specific so it's a wrong to put such workarounds here. Also 
please user command and not extcmd since you have no arguments.

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


