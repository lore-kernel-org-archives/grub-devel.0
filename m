Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KWrqR-0005tF-5P
	for mharc-grub-devel@gnu.org; Sat, 23 Aug 2008 08:03:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KWrqP-0005sy-Sa
	for grub-devel@gnu.org; Sat, 23 Aug 2008 08:03:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KWrqP-0005sl-87
	for grub-devel@gnu.org; Sat, 23 Aug 2008 08:03:49 -0400
Received: from [199.232.76.173] (port=45323 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KWrqO-0005si-TL
	for grub-devel@gnu.org; Sat, 23 Aug 2008 08:03:48 -0400
Received: from aybabtu.com ([69.60.117.155]:33277)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KWrqO-000499-L4
	for grub-devel@gnu.org; Sat, 23 Aug 2008 08:03:48 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KWrhF-0007Fy-Km
	for grub-devel@gnu.org; Sat, 23 Aug 2008 13:54:23 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KWrow-0007nn-Tx
	for grub-devel@gnu.org; Sat, 23 Aug 2008 14:02:18 +0200
Date: Sat, 23 Aug 2008 14:02:18 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080823120218.GB29813@thorin>
References: <D66EB55D-9B5F-443D-BFBC-55A159876879@flyn.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <D66EB55D-9B5F-443D-BFBC-55A159876879@flyn.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Modifying GRUB to read DMI data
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
X-List-Received-Date: Sat, 23 Aug 2008 12:03:50 -0000

On Fri, Aug 22, 2008 at 05:56:52PM -0400, W. Michael Petullo wrote:
> I am interested in modifying GRUB to read DMI data from my BIOS  
> (i.e., the data dmidecode reads). The SMBIOS specification seems to  
> state that the Plug-n-Play function interface is deprecated while the  
> table-based interface requires a processor running in 32- or 64-bit  
> protected mode. Does anyone know where I could find information on a  
> non-deprecated method to read DMI data while in real mode?

But you just said this can be done by parsing tables in i386 32-bit mode,
why not just do that?

Btw, which information do you need to obtain from there?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


