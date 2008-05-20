Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JyUqZ-0000gR-Ms
	for mharc-grub-devel@gnu.org; Tue, 20 May 2008 12:37:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JyUqX-0000gL-62
	for grub-devel@gnu.org; Tue, 20 May 2008 12:37:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JyUqU-0000g8-Mo
	for grub-devel@gnu.org; Tue, 20 May 2008 12:37:51 -0400
Received: from [199.232.76.173] (port=33586 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JyUqU-0000g3-Jc
	for grub-devel@gnu.org; Tue, 20 May 2008 12:37:50 -0400
Received: from rn-out-0910.google.com ([64.233.170.186]:2455)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1JyUqU-0008Q6-AD
	for grub-devel@gnu.org; Tue, 20 May 2008 12:37:50 -0400
Received: by rn-out-0910.google.com with SMTP id j77so89896rne.7
	for <grub-devel@gnu.org>; Tue, 20 May 2008 09:37:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=PpFPiSLjw7HtFWzJtCGTLSYPyBJazavFS9S1cMPnqq4=;
	b=yHikWgwsH2c8nPT1/rOUmVGulSorJj4JAlqh/hbHdH5OZEPH+wj77+Qr7JoXsFN7lZPwPdQVlDBXiXg2PWMWmGL1mBLlVTh1z8OYW1oUXR+EMEeW5mCJgRdIzzXGeuq94aqVWfTuvzt7+Maj2Nd8D8/803vN1Lz0AKMgknK79X4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=toAcQTP7JhKvWtlsMggUIga+0fO5VZHSlRwCmVEtsxUppkBaXVPaukkqhLDkbZaDhFXmAbqKkFpu7A4VmrX7oHA0hWcHoeguskUIV5r+CKPz7M9Via2bURk75llotQAMCpZfRrVQJBe3gOO8A1FCCEYCxd75zp1YnU/gJvcewno=
Received: by 10.115.76.1 with SMTP id d1mr9055822wal.228.1211301468162;
	Tue, 20 May 2008 09:37:48 -0700 (PDT)
Received: by 10.114.202.9 with HTTP; Tue, 20 May 2008 09:37:48 -0700 (PDT)
Message-ID: <b6a2187b0805200937v51a4b53ake64463fde48cd8cc@mail.gmail.com>
Date: Wed, 21 May 2008 00:37:48 +0800
From: "Jeff Chua" <jeff.chua.linux@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200805120946.44036.isaacmarcos100010@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200805080454.54578.isaacmarcos100010@gmail.com>
	<200805081153.24513.isaacmarcos100010@gmail.com>
	<1210284927.9311.9.camel@dv>
	<200805120946.44036.isaacmarcos100010@gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Cc: Pavel Roskin <proski@gnu.org>
Subject: Re: grub-probe gets a segfault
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
X-List-Received-Date: Tue, 20 May 2008 16:37:53 -0000

On Mon, May 12, 2008 at 10:16 PM, Isaac M. Marcos
<isaacmarcos100010@gmail.com> wrote:
> On Thursday 08 May 2008 17:45:27 Pavel Roskin wrote:
>> On Thu, 2008-05-08 at 11:53 -0430, Isaac M. Marcos wrote:
>> > >  Try the CVS version.  Try debugging the codedump.
>> >
>
> Done, same segfault.

I'm seeing a similar segmentation fault today on a new Dell R200
(quad-core). The same version (everything the same) works on my
dual-core X60s.

Command is 'grub-probe -d /dev/sda14'

Using an older CVS version from February works fine. I'll need to
verify further as the older grub version is run on 2.6.25-rc and now
I'm in 2.6.26-rc3. Don't know whether that makes a difference. And
partition is reiserfs.

Jeff.


