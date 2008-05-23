Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JzXff-0001cG-J9
	for mharc-grub-devel@gnu.org; Fri, 23 May 2008 09:50:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JzXfd-0001a4-Vg
	for grub-devel@gnu.org; Fri, 23 May 2008 09:50:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JzXfd-0001Yu-4q
	for grub-devel@gnu.org; Fri, 23 May 2008 09:50:57 -0400
Received: from [199.232.76.173] (port=47241 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JzXfc-0001YQ-Ub
	for grub-devel@gnu.org; Fri, 23 May 2008 09:50:56 -0400
Received: from wa-out-1112.google.com ([209.85.146.181]:35134)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <julien.ranc@gmail.com>) id 1JzXfc-0003rL-Pv
	for grub-devel@gnu.org; Fri, 23 May 2008 09:50:57 -0400
Received: by wa-out-1112.google.com with SMTP id m34so941772wag.10
	for <grub-devel@gnu.org>; Fri, 23 May 2008 06:50:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=6eBC1ltrC8OepcKwiVhypkJtO68khd5dKymtEhIRwGU=;
	b=qc1M1W5XzR1luJSRcJjQzjwyGXdMnHH+V0YNM+1hCBcosZJwVTESjLPOSztn3iwMqhfQgikMl2TJ3jfQtRRcbdw42mlVjcjE7q/92d3F24RfdNKySLoDpVL/p3VIVyDuuY3amSL48+fZsgLyvGfRWFdkbyQsB1ibo9qMYn1hsfs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=K9PszwEw2nhHh3X4ngLOuDwI8pbNxnV5AmRudXBWDvBa0sPjRlXpnJtHAB/XSXbPYG3j/aMSHoZUeurt6i8K3tjY55WAiY5FNFqagz1rX3KLoYTv6I7k7JZ6UhD5v56tj4p8ICbLo9pVulTp+lGnILRxHqq55KuD8McmjaiZ8b4=
Received: by 10.115.32.1 with SMTP id k1mr1727971waj.107.1211550653669;
	Fri, 23 May 2008 06:50:53 -0700 (PDT)
Received: by 10.114.171.2 with HTTP; Fri, 23 May 2008 06:50:53 -0700 (PDT)
Message-ID: <ed88bdf20805230650j6540449h34a7d53eb9e33a7e@mail.gmail.com>
Date: Fri, 23 May 2008 15:50:53 +0200
From: "Julien Ranc" <julien.ranc@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [RFC] Grub2 lock and password implementation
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
X-List-Received-Date: Fri, 23 May 2008 13:50:58 -0000

Some months ago, I started working on this part, but it didn't go far,
and I abandonned it mainly because of a lack of time.
I'd like to take some time to work on it again, this time until it
(hopefully) gets accepted into Grub2.
I'll try in this mail to describe how I propose to implement these 2 features.
All comments, remarks will be highly appreciated.

What is needed / wanted ?

All functions of Grub legacy should be offered. The authentication
should be made extensible, in order to easily support various kind of
authentication: password-based, network-based, two-factor, or any
fancy authentication method one would think of.

In order to achieve this, I propose to implement the following infrastructure:

An "authentication" module. It would be in charge of:
 - (un)registering authentication methods,
 - managing user authentication state,
 - storing defined authentication data. This module would manage only
one authentication challenge at a time.
 - asking the authentication method for user credential to check
against authentication data when and as required.

Several "authentication method".
These modules would implement various authentication methods. An
authentication method would be in charge of storing authentication
data (whatever it is), asking user credentials, comparing user input
to authentication data and deciding whether the user succeeded or
failed. I am thinking of implementing, as a start:
 - Plain text password: insecure, but very easy to implement, and can
be useful for tests, and would ensure compatibility with Grub Legacy.
 - MD5 summed password. More secure, and required for compatibility
with Grub Legacy
 - probably also SHA-256: Even more secure since MD5 collisions exist.

An "authentication_data" structure,
It would store data relative to the authentication challenge (data
used by the authentication module, and opaque data used and controlled
by the authentication method). For example: plain text password, MD5
hash, a public RSA key read from a file specified in the grub
configuration file, etc)

Two new Grub 2 commands: lock and password. These commands, along with
parameters, and use cases are describes below.

The password command:

This command would register an authentication challenge in the
authentication module. The call to this command in transparent to the
user (nothing displayed on screen, no user interaction needed). The
command parameters would be:
password --type AUTH_METHOD_NAME [authentication method parameters]
The AUTH_METHOD_NAME parameter is used to call the authentication
method handler that registered with this name. It could be, for
example "plain" for plain texts, "md5", "sha256", etc.
Then, the authentication method would be called to set up an
"authentication_data" structure. It would be passed all the
[authentication method parameters] in order to fill the opaque data in
the structure.

The lock command:
This command would block the execution of the script until the user
correctly authenticate. If the user correctly authenticated
previously, and the password had not been changed (via a password
command) since, then the lock command would return without locking the
user again.
I imagine two uses of the lock command: Firstly alone, with no
additional parameter. This would use the latest defined authentication
data. Or with the same exact syntax as the password command. This
would lead to the following syntax:
lock [--type AUTH_METHOD_NAME [authentication method parameters]]


--
Julien RANC
julien.ranc@gmail.com


