Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K11pR-0007Iu-Bu
	for mharc-grub-devel@gnu.org; Tue, 27 May 2008 12:15:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K11pQ-0007IB-Ag
	for grub-devel@gnu.org; Tue, 27 May 2008 12:15:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K11pP-0007Hm-Pw
	for grub-devel@gnu.org; Tue, 27 May 2008 12:15:11 -0400
Received: from [199.232.76.173] (port=57418 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K11pP-0007Hd-MM
	for grub-devel@gnu.org; Tue, 27 May 2008 12:15:11 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:28993)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <urjaman@gmail.com>) id 1K11pP-0000np-IT
	for grub-devel@gnu.org; Tue, 27 May 2008 12:15:11 -0400
Received: by fg-out-1718.google.com with SMTP id l26so1840261fgb.30
	for <grub-devel@gnu.org>; Tue, 27 May 2008 09:15:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=saFddP13Nd2Cjjecqxxkor+VyId+A5tS+VBWJzROWWg=;
	b=NJ8dLpRBwqJLnMJXNRsV2AnV1Tt+9yq9FmJ1DcNXKGc0DI7U8/1fzJqEbVVjiYPm6gdjN3N4t+TbliPiV4WZNDHlwyM5pyCtr+MqJlY8TIL1jcNBKrwKo0OsMBQSrjVdQADfNiWCJfjMgbk1lX+zropjGOenKf4NkkbDEqAF1ss=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=gLafZX84Pmk3+T9M88196H3APWaxrbJcu01MEK3qNQw71G0ywOAGm3Xx+Rm8DQ/8QFoeHmG4+NHd2NaD5+B0z2HKmH+hYJ0ih8a7fs3G5JwmJOjovOttVrW+BnlH3pbZMTqDB/o6nh8m/divAC07CTkAr4SrUGsPPeK0FWHLr+U=
Received: by 10.86.100.19 with SMTP id x19mr2445937fgb.12.1211904909041;
	Tue, 27 May 2008 09:15:09 -0700 (PDT)
Received: by 10.86.65.7 with HTTP; Tue, 27 May 2008 09:15:09 -0700 (PDT)
Message-ID: <460f92b70805270915j49480a01ue37b78dce606f627@mail.gmail.com>
Date: Tue, 27 May 2008 19:15:09 +0300
From: "Urja Rannikko" <urjaman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1211903962.29738.21.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <bda1cfca0805261836m6e44c78bjda1cfe88335b8754@mail.gmail.com>
	<1211903962.29738.21.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Replacing the legacy "map" command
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
X-List-Received-Date: Tue, 27 May 2008 16:15:12 -0000

>
> By the way, I can imagine that some kernels not loaded with
> "chainloader" may benefit from the remapping as well.
>
> Again, I'd like to see the command name shortened, perhaps to "drivemap"
> or "map".  It's not like users will need to distinguish BIOS and
> non-BIOS mappings.
>

[/lurkermode]

Since the mapping (internally) works on bios drive numbers, the
simplest syntax i think of would be
map [oldhex newhex] ...
eg. map 0x81 0x80 0x80 0x81
would swap the first two drives.

For grub, i'd suggest
map [olddrive newdrive] ...
eg. map (hd1) (hd0) (hd0) (hd1)

I don't know whether the brevity of this format is very user friendly,
but it would work very well for me

The map command would just store the given parameters (converted to
bios hex drive numbers) to a table/array.
When the boot command is issued, grub would install an int 0x13
handler that uses this data as an lookup table
to convert requests and "forward" them to the original int 0x13 handler.


[lurkermode]

-- 
urjaman


