Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JcfTg-00026p-Q2
	for mharc-grub-devel@gnu.org; Fri, 21 Mar 2008 07:32:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JcfTe-00024F-U3
	for grub-devel@gnu.org; Fri, 21 Mar 2008 07:32:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JcfTd-00022K-IG
	for grub-devel@gnu.org; Fri, 21 Mar 2008 07:32:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JcfTd-00022D-C5
	for grub-devel@gnu.org; Fri, 21 Mar 2008 07:32:01 -0400
Received: from ti-out-0910.google.com ([209.85.142.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JcfTc-0008IL-2A
	for grub-devel@gnu.org; Fri, 21 Mar 2008 07:32:01 -0400
Received: by ti-out-0910.google.com with SMTP id a20so481307tia.10
	for <grub-devel@gnu.org>; Fri, 21 Mar 2008 04:31:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=hz5M8ytgsh5g2+yJ+2HSJtcfoowiAoS9LXuioJSLV7o=;
	b=UIx8wz1bIFVAk9/iPzBWGZVVQPACiBfRagI+vqQ0egN1Ag5NjtSOFGsrd800ywfJV4ZSzbaSHJt4MvqWjUKt1QPA4d0zlBukx/ROOYW2Z/RvvwFNXNBnMcPxqL81ijREhHhECLG2UqxIbVVpdHJjFmypm0oP3xHg7LVzSu1t3bw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Ai7F2M89d3I2UCw6AX1KyTGTvIAdB+Xodi6aqM2ElQnPQcLGDgujW51X5Sjspe4iMCdgwg+AKrJGyNCjNYJXWW9xoMSUx7bf7no7/voJuz6tIUp2onAhFbhgVZmTpCoB3eFgSQ1TvTvq6ZiSp5GEvcjxE//Oucz05FFlWtxfGvA=
Received: by 10.110.42.13 with SMTP id p13mr885657tip.34.1206099115998;
	Fri, 21 Mar 2008 04:31:55 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Fri, 21 Mar 2008 04:31:55 -0700 (PDT)
Message-ID: <ca0f59980803210431gb9c4b74i74b1c1301d881943@mail.gmail.com>
Date: Fri, 21 Mar 2008 19:31:55 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980803210157v3c3467bh2e25e5d5754eaf33@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080320040905.9tndjqzqf4so880g@webmail.spamcop.net>
	<ca0f59980803200528p6879cf6an2f06565947e78fb3@mail.gmail.com>
	<1206030362.31267.48.camel@dv>
	<ca0f59980803210157v3c3467bh2e25e5d5754eaf33@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Proposal for savedefault implementation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 21 Mar 2008 11:32:03 -0000

Hi,

I'm think about the following implementation, please see if it's all right.

Config information is saved in a file named `defaults' in the grub
directory, it's format is something like this:

GRUBENV \0
key1=value1 \0
key2=value2 \0
...
keyN=valueN \0 \0

This file should be at least 8192 bytes, this should be ok for most file system.

In grub2, we use load_exports to load global variables, and
save_exports to save them. For example:

load_exports

menuentry "aa" {
  default=0
  export default
  save_exports
}

menuentry "bb" {
  default=1
  export default
  save_exports
}

we can also add a new tool such as grub-editenv to edit the config file.

-- 
Bean


